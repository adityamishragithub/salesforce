import { LightningElement, track, wire } from 'lwc';
import getDeploymentsByUser from '@salesforce/apex/DeploymentReportController.getDeploymentsByUser';
import getDeploymentSummaryCounts from '@salesforce/apex/DeploymentReportController.getDeploymentSummaryCounts';
import getUsers from '@salesforce/apex/UserController.getAllUsers'; // we'll fetch all users

export default class DeploymentReportUpdated extends LightningElement {
    @track users = [];
    @track selectedUserId = '';
    @track deployments = [];
    @track chartData = [];
    chart;

    columns = [
        { label: 'Id', fieldName: 'Id' },
        { label: 'Status', fieldName: 'Status' },
        { label: 'Created Date', fieldName: 'CreatedDate', type: 'date' }
    ];

    connectedCallback() {
        this.loadUsers();
    }

    loadUsers() {
        getUsers()
            .then(result => {
                this.users = result.map(u => ({ label: u.Name, value: u.Id }));
            })
            .catch(error => console.error(error));
    }

    handleUserChange(event) {
        this.selectedUserId = event.detail.value;
        this.loadDeployments();
    }

    loadDeployments() {
        if (!this.selectedUserId) return;

        getDeploymentsByUser({ userId: this.selectedUserId })
            .then(result => {
                this.deployments = result;
            })
            .catch(error => console.error(error));

        getDeploymentSummaryCounts({ userId: this.selectedUserId })
            .then(summary => {
                this.chartData = [
                    { name: 'Success', value: summary.success },
                    { name: 'Failed', value: summary.failed }
                ];
                this.renderChart();
            })
            .catch(error => console.error(error));
    }

    renderChart() {
        const canvas = this.template.querySelector('canvas');
        if (!canvas) return;

        const ctx = canvas.getContext('2d');
        if (this.chart) this.chart.destroy();

        this.chart = new window.Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: this.chartData.map(d => d.name),
                datasets: [{
                    data: this.chartData.map(d => d.value),
                    backgroundColor: ['#28a745', '#dc3545']
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { position: 'bottom' } }
            }
        });
    }
}
