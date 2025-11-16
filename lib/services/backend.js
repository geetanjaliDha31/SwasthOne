// api.js
import axios from 'axios'

// Use proxy in dev, absolute URL in prod
const API_BASE_URL = import.meta.env.DEV
  ? '/api'
  : 'https://swasth-one.onrender.com/api'

const apiClient = axios.create({
  baseURL: API_BASE_URL,
  timeout: 50000,
  headers: { 'Content-Type': 'application/json' },
  // withCredentials: true, // only if you actually need cookies/Authorization
})

console.log('[API baseURL]', apiClient.defaults.baseURL)

// Reports API
export const reportsAPI = {
  create: (data) => apiClient.post('/reports', data),
  getAll: (params) => apiClient.get('/reports', { params }),
  getById: (reportId) => apiClient.get(`/reports/${reportId}`),
  updateStatus: (reportId, status, comments) =>
    apiClient.patch(`/reports/${reportId}/status`, { status, comments }),
  batchUpload: (reports) => apiClient.post('/reports/batch', { reports }),
}

// Analytics API
export const analyticsAPI = {
  getDashboard: () => apiClient.get('/analytics/dashboard'),
  getHeatmap: (params) => apiClient.get('/analytics/heatmap', { params }),
  getTrends: (params) => apiClient.get('/analytics/trends', { params }),
}

// Alerts API
export const alertsAPI = {
  getAll: (params) => apiClient.get('/alerts', { params }),
  create: (data) => apiClient.post('/alerts', data), 
  resolve: (id, data) => apiClient.patch(`/alerts/${id}/resolve`, data),
}

// export default apiClient





// React Native

import axios from 'axios';

// Update with your Render backend URL
const BACKEND_URL = 'https://swasth-one.onrender.com/api';

const api = axios.create({
  baseURL: BACKEND_URL,
  timeout: 15000
});

export const reportAPI = {
  // Submit text report
  submitTextReport: async (data) => {
    try {
      const response = await api.post('/reports', {
        sourceChannel: 'MobileApp-Text',
        reportType: data.reportType,
        diseaseDetails: {
          diseaseName: data.disease
        },
        location: {
          state: data.state,
          district: data.district,
          pincode: data.pincode
        },
        caseDetails: {
          affectedCount: parseInt(data.cases),
          deathCount: parseInt(data.deaths)
        },
        severity: data.severity,
        reporter: {
          name: data.name,
          phone: data.phone,
          role: 'Citizen'
        }
      });

      console.log('✅ Report submitted:', response.data.reportId);
      return { success: true, data: response.data };
    } catch (error) {
      console.error('❌ Error:', error.message);
      return { success: false, error: error.message };
    }
  },

  // Get recent reports (real-time)
  getReports: async () => {
    try {
      const response = await api.get('/reports?limit=10&sort=-createdAt');
      return { success: true, data: response.data.data };
    } catch (error) {
      return { success: false, error: error.message };
    }
  },

  // Get dashboard stats
  getDashboard: async () => {
    try {
      const response = await api.get('/analytics/dashboard');
      return { success: true, data: response.data };
    } catch (error) {
      return { success: false, error: error.message };
    }
  },

  // Submit voice report
  submitVoiceReport: async (parsedData) => {
    try {
      const response = await api.post('/reports', {
        sourceChannel: 'MobileApp-Voice',
        reportType: 'Human',
        diseaseDetails: {
          diseaseName: parsedData.disease
        },
        location: {
          state: 'Unknown',
          district: parsedData.location || 'Unknown',
          pincode: 'Unknown'
        },
        caseDetails: {
          affectedCount: parsedData.cases || 1,
          deathCount: parsedData.deaths || 0
        },
        severity: parsedData.deaths > 0 ? 'Critical' : 'High',
        reporter: {
          name: 'Voice Reporter',
          phone: 'Unknown',
          role: 'Citizen'
        }
      });

      return { success: true, data: response.data };
    } catch (error) {
      return { success: false, error: error.message };
    }
  }
};

export default api;
