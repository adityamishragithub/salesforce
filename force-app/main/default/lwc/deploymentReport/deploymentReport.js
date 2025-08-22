import { LightningElement, track } from 'lwc';
import getDeploymentData from '@salesforce/apex/DeploymentReportController.getDeploymentData';
import ChartJS from '@salesforce/resourceUrl/ChartJS';
import { loadScript } from 'lightning/platformResourceLoader';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class DeploymentReport extends LightningElement {
    @track deployments;
    @track error;
    @track isLoading = false;
    chart;
    chartJsInitialized = false;

    columns = [
        { label: 'ID', fieldName: 'id', type: 'text' }, 
        { 
            label: 'Status', 
            fieldName: 'status',
            type: 'text',
            cellAttributes: {
                iconName: { fieldName: 'statusIcon' },
                iconPosition: 'left',
                class: { fieldName: 'statusClass' }
            }
        },
        { label: 'Start Date', fieldName: 'startDate', type: 'date' },
        { label: 'End Date', fieldName: 'completedDate', type: 'date' },
        { label: 'Tests Total', fieldName: 'testsTotal', type: 'number' },
        { label: 'Tests Completed', fieldName: 'testsCompleted', type: 'number' },
        { label: 'Component Errors', fieldName: 'componentErrors', type: 'number' },
        { label: 'Components Deployed', fieldName: 'componentsDeployed', type: 'number' }
    ];

    get isEmpty() {
        return !this.deployments || this.deployments.length === 0;
    }

    connectedCallback() {
        this.loadDeployments();
    }

    renderedCallback() {
        if (this.chartJsInitialized) return;
        this.chartJsInitialized = true;

        loadScript(this, ChartJS + '/Chart.min.js')
            .then(() => {
                if (this.deployments) {
                    this.renderChart();
                }
            })
            .catch(error => {
                this.error = error;
            });
    }

    loadDeployments() {
        this.isLoading = true;
        getDeploymentData({ limitSize: 50 })
            .then(result => {
                // Add icons and row classes
                this.deployments = result.map(d => ({
                    ...d,
                    statusIcon: d.status === 'Succeeded' ? 'utility:success' : 'utility:error',
                    statusClass: d.status === 'Succeeded' ? 'slds-text-color_success' : 'slds-text-color_error'
                }));
                this.error = undefined;
                this.renderChart();
                this.showToast('Success', 'Deployment data refreshed successfully!', 'success');
            })
            .catch(error => {
                this.error = error.body ? error.body.message : error.message;
                this.deployments = undefined;
                this.showToast('Error', this.error, 'error');
            })
            .finally(() => {
                this.isLoading = false;
            });
    }

    handleRefresh() {
        this.loadDeployments();
    }

    renderChart() {
        if (!this.template.querySelector('canvas')) return;

        let successCount = this.deployments?.filter(d => d.status === 'Succeeded').length || 0;
        let failedCount = this.deployments?.filter(d => d.status !== 'Succeeded').length || 0;

        const ctx = this.template.querySelector('canvas').getContext('2d');

        if (this.chart) {
            this.chart.destroy();
        }

        this.chart = new Chart(ctx, {
            type: 'pie',
            data: {
                labels: ['Success', 'Failure'],
                datasets: [{
                    data: [successCount, failedCount],
                    backgroundColor: ['#6bcdebff', '#417fe4ff'],
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                animation: {
                    animateScale: true,
                    animateRotate: true
                }
            }
        });
    }

    getRowClass(row) {
        return row.status === 'Succeeded' ? 'success-row' : '';
    }

    showToast(title, message, variant) {
        this.dispatchEvent(new ShowToastEvent({
            title,
            message,
            variant
        }));
    }
}
