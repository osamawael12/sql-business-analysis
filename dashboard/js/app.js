const API_URL = 'http://127.0.0.1:5000';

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
        const ctx = document.getElementById('revenueChart');
        if (!data || data.length === 0 || !ctx) return;

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: data.map(item => `${getNum(item, 'order_year')}-${getNum(item, 'order_month')}`),
                datasets: [{
                    label: 'Monthly Revenue',
                    data: data.map(item => getNum(item, 'monthly_revenue')),
                    borderColor: '#38bdf8',
                    backgroundColor: 'rgba(56, 189, 248, 0.1)',
                    fill: true,
                    tension: 0.4
                }]
            }
        });
    } catch (e) { console.error("Revenue Chart Failed", e); }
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
                    borderRadius: 5
                }]
            }
        });
    } catch (e) { console.error("Region Chart Failed", e); }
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
            }
        });
    } catch (e) { console.error("Top Products Failed", e); }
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
            }
        });
    } catch (e) { console.error("Segments Chart Failed", e); }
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
});

// تفعيل زر الـ Light/Dark Mode
if(document.getElementById('themeBtn')) {
    document.getElementById('themeBtn').addEventListener('click', () => {
        document.body.classList.toggle('light-mode');
    });
}