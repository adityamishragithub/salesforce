import { LightningElement, track } from 'lwc';
import { loadScript } from 'lightning/platformResourceLoader';
import chartJs from '@salesforce/resourceUrl/chartJs';
import getFailedJobs from '@salesforce/apex/DataFailureController.getFailedJobs';

export default class DataFailureMonitor extends LightningElement {
    @track rows = [];
    startDate;
    endDate;
    selectedTypes = ['BatchApex', 'Queueable', 'Future', 'ScheduledApex'];
    chart;
    chartInitialized = false;

    typeOptions = [
        { label: 'Batch Apex', value: 'BatchApex' },
        { label: 'Queueable', value: 'Queueable' },
        { label: 'Future', value: 'Future' },
        { label: 'Scheduled Apex', value: 'ScheduledApex' }
    ];

    columns = [
        { label: 'Class', fieldName: 'className' },
        { label: 'Job Type', fieldName: 'jobType' },
        { label: 'Status', type: 'customStatus', fieldName: 'status' },
        { label: '# Errors', fieldName: 'numberOfErrors', type: 'number' },
        { label: 'Extended Status', fieldName: 'extendedStatus' },
        { label: 'Created', fieldName: 'createdDate', type: 'date',
          typeAttributes: { hour: '2-digit', minute: '2-digit' } },
        { label: 'Completed', fieldName: 'completedDate', type: 'date',
          typeAttributes: { hour: '2-digit', minute: '2-digit' } }
    ];

    async renderedCallback() {
        if (this.chartInitialized) return;
        this.chartInitialized = true;
        await loadScript(this, chartJs);
        this.initializeChart();
    }

    initializeChart() {
        const ctx = this.template.querySelector('.pieChart');
        if (!ctx) return;

        this.chart = new Chart(ctx, {
            type: 'pie',
            data: {
                labels: ['Failed/Aborted', 'Processing', 'Success'],
                datasets: [{
                    data: [0, 0, 0],
                    backgroundColor: ['#ef4444', '#facc15', '#22c55e'],
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' },
                    title: { display: true, text: 'Job Status Summary' }
                }
            }
        });
    }

    updateChart() {
        if (!this.chart) return;

        const failed = this.rows.filter(r => r.badgeClass === 'row-failed').length;
        const processing = this.rows.filter(r => r.badgeClass === 'row-warning').length;
        const success = this.rows.filter(r => r.badgeClass === 'row-success').length;

        this.chart.data.datasets[0].data = [failed, processing, success];
        this.chart.update();
    }

    async refresh() {
        try {
            const data = await getFailedJobs({
                startDate: this.startDate,
                endDate: this.endDate,
                types: this.selectedTypes,
                limitSize: 500
            });

            this.rows = (data || []).map(r => {
                let badgeClass = '';
                if (r.status === 'Failed' || r.status === 'Aborted' || (r.numberOfErrors || 0) > 0) {
                    badgeClass = 'row-failed';
                } else if (r.status === 'Processing' || r.status === 'Preparing') {
                    badgeClass = 'row-warning';
                } else if (r.status === 'Completed') {
                    badgeClass = 'row-success';
                }
                return { ...r, badgeClass };
            });

            this.updateChart();
        } catch (err) {
            console.error(err);
        }
    }

    handleStartChange(e) { this.startDate = e.target.value; }
    handleEndChange(e) { this.endDate = e.target.value; }
    handleTypesChange(e) { this.selectedTypes = e.detail.value; }
}
