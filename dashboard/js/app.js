const API_URL = '';
let monthlySalesData = [];
let revenueChartInstance = null;

/* =========================================
   دوال ذكية لسحب البيانات بدون مشاكل الحروف
========================================= */
async function fetchData(endpoint) {
    try {
        const response = await fetch(`${API_URL}/${endpoint}`);
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        return await response.json();
    } catch (e) {
        console.error(`Error in ${endpoint}:`, e);
        return null;
    }
}

// دالة لجلب الأرقام متجاهلة حالة الحروف (كابيتال أو سمول)
function getNum(item, keyName) {
    if (!item) return 0;
    const actualKey = Object.keys(item).find(k => k.toLowerCase() === keyName.toLowerCase());
    return actualKey && item[actualKey] ? Number(item[actualKey]) : 0;
}

// دالة لجلب النصوص متجاهلة حالة الحروف
function getStr(item, keyName) {
    if (!item) return '';
    const actualKey = Object.keys(item).find(k => k.toLowerCase() === keyName.toLowerCase());
    return actualKey ? String(item[actualKey]) : 'Unknown';
}

function setInsightCard(id, value) {
    const element = document.getElementById(id);
    if (element) element.innerText = value;
}

function parseDateInput(value) {
    return value ? new Date(value) : null;
}

function recordToMonthDate(item) {
    const year = getNum(item, 'order_year');
    const month = getNum(item, 'order_month');
    if (!year || !month) return null;
    return new Date(year, month - 1, 1);
}

function filterMonthlyData(data) {
    const startDate = parseDateInput(document.getElementById('startDate').value);
    const endDate = parseDateInput(document.getElementById('endDate').value);
    if (!startDate && !endDate) return data;
    return data.filter(item => {
        const date = recordToMonthDate(item);
        if (!date) return false;
        if (startDate && date < startDate) return false;
        if (endDate && date > endDate) return false;
        return true;
    });
}

function downloadCSV(records, filename) {
    if (!records || records.length === 0) {
        alert('لا توجد بيانات للتصدير');
        return;
    }

    const headers = Object.keys(records[0]);
    const csvRows = [headers.join(',')];

    records.forEach(row => {
        csvRows.push(headers.map(field => {
            const value = row[field] === null || row[field] === undefined ? '' : String(row[field]);
            return `"${value.replace(/"/g, '""')}"`;
        }).join(','));
    });

    const blob = new Blob([csvRows.join('\n')], { type: 'text/csv;charset=utf-8;' });
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.setAttribute('download', filename);
    link.click();
}


/* =========================================
   1. الكاردات (KPIs)
========================================= */
async function loadKPIs() {
    try {
        const data = await fetchData('kpis');
        if (data && data.length > 0) {
            const kpi = data[0];
            document.getElementById('revenue').innerText = '$' + Math.round(getNum(kpi, 'total_revenue')).toLocaleString();
            document.getElementById('profit').innerText = '$' + Math.round(getNum(kpi, 'total_profit')).toLocaleString();
            document.getElementById('orders').innerText = getNum(kpi, 'total_orders').toLocaleString();
            document.getElementById('customers').innerText = getNum(kpi, 'total_customers').toLocaleString();
        }
    } catch (e) { console.error("KPIs Failed", e); }
}


/* =========================================
   2. مبيعات الشهور (الترند)
========================================= */
async function loadRevenueChart() {
    try {
        const data = await fetchData('monthly-sales');
        if (!data || data.length === 0) return;
        monthlySalesData = data;
        renderRevenueChart(filterMonthlyData(monthlySalesData));
    } catch (e) {
        console.error('Revenue Chart Failed', e);
    }
}

function renderRevenueChart(data) {
    const ctx = document.getElementById('revenueChart');
    if (!ctx) return;
    if (revenueChartInstance) revenueChartInstance.destroy();

    const labels = data.map(item => `${getNum(item, 'order_year')}-${String(getNum(item, 'order_month')).padStart(2, '0')}`);
    const values = data.map(item => getNum(item, 'monthly_revenue'));

    revenueChartInstance = new Chart(ctx, {
        type: 'line',
        data: {
            labels,
            datasets: [{
                label: 'Monthly Revenue',
                data: values,
                borderColor: '#38bdf8',
                backgroundColor: 'rgba(56, 189, 248, 0.12)',
                fill: true,
                tension: 0.3,
                pointRadius: 3,
                pointBackgroundColor: '#38bdf8'
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false }
            }
        }
    });
}


/* =========================================
   3. مبيعات المناطق
========================================= */
async function loadRegionChart() {
    try {
        const data = await fetchData('regional-sales');
        const ctx = document.getElementById('regionChart');
        if (!data || data.length === 0 || !ctx) return;

        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: data.map(item => getStr(item, 'region')),
                datasets: [{
                    label: 'Total Sales',
                    data: data.map(item => getNum(item, 'total_sales')),
                    backgroundColor: '#38bdf8',
                    borderRadius: 8
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });

        if (data.length > 0) {
            const topRegion = data.reduce((best, row) => getNum(row, 'total_sales') > getNum(best, 'total_sales') ? row : best, data[0]);
            setInsightCard('topRegion', getStr(topRegion, 'region'));
        }
    } catch (e) {
        console.error('Region Chart Failed', e);
    }
}


/* =========================================
   4. أفضل المنتجات
========================================= */
async function loadTopProductsChart() {
    try {
        const data = await fetchData('top-products');
        const ctx = document.getElementById('topProductsChart');
        if (!data || data.length === 0 || !ctx) return;

        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: data.map(item => getStr(item, 'product_name')),
                datasets: [{
                    data: data.map(item => getNum(item, 'total_sales')),
                    backgroundColor: ['#38bdf8', '#fbbf24', '#f87171', '#34d399', '#a78bfa']
                }]
            },
            options: { responsive: true }
        });

        if (data.length > 0) {
            setInsightCard('bestProduct', getStr(data[0], 'product_name'));
            const lowSales = [...data].sort((a, b) => getNum(a, 'total_sales') - getNum(b, 'total_sales')).slice(0, 3);
            setInsightCard('riskProducts', lowSales.map(item => getStr(item, 'product_name')).join(', ') || 'N/A');
        }
    } catch (e) {
        console.error('Top Products Failed', e);
    }
}


/* =========================================
   5. شرائح العملاء
========================================= */
async function loadCustomerSegmentsChart() {
    try {
        const data = await fetchData('customer-segments');
        const ctx = document.getElementById('customerSegmentChart');
        if (!data || data.length === 0 || !ctx) return;

        new Chart(ctx, {
            type: 'pie',
            data: {
                labels: data.map(item => getStr(item, 'customer_segment')),
                datasets: [{
                    data: data.map(item => getNum(item, 'total_customers')),
                    backgroundColor: ['#6366f1', '#ec4899', '#f59e0b', '#10b981']
                }]
            },
            options: { responsive: true }
        });
    } catch (e) {
        console.error('Segments Chart Failed', e);
    }
}

function updateDateFilter() {
    if (monthlySalesData && monthlySalesData.length > 0) {
        renderRevenueChart(filterMonthlyData(monthlySalesData));
    }
}

function initControls() {
    const exportBtn = document.getElementById('exportBtn');
    const themeBtn = document.getElementById('themeBtn');
    const startDate = document.getElementById('startDate');
    const endDate = document.getElementById('endDate');

    exportBtn?.addEventListener('click', () => downloadCSV(monthlySalesData, 'monthly_sales.csv'));
    themeBtn?.addEventListener('click', () => {
        document.body.classList.toggle('light-mode');
        const isLight = document.body.classList.contains('light-mode');
        localStorage.setItem('dashboardTheme', isLight ? 'light' : 'dark');
    });

    startDate?.addEventListener('change', updateDateFilter);
    endDate?.addEventListener('change', updateDateFilter);

    const savedTheme = localStorage.getItem('dashboardTheme');
    if (savedTheme === 'light') {
        document.body.classList.add('light-mode');
    }
}

/* =========================================
   التشغيل الأساسي
========================================= */
document.addEventListener('DOMContentLoaded', () => {
    loadKPIs();
    loadRevenueChart();
    loadRegionChart();
    loadTopProductsChart();
    loadCustomerSegmentsChart();
    initControls();
});