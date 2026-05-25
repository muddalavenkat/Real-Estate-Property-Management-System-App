import { LightningElement, track } from 'lwc';

import getProperties from '@salesforce/apex/PropertyController.getProperties';
import getPropertyCount from '@salesforce/apex/PropertyController.getPropertyCount';

const columns = [
    { label: 'Property Name', fieldName: 'Name' },
    { label: 'City', fieldName: 'City__c' },
    { label: 'State', fieldName: 'State__c' },
    { label: 'Rent', fieldName: 'Rent__c', type: 'currency' },
    { label: 'Status', fieldName: 'Status__c' },
    { label: 'Furnishing', fieldName: 'Furnishing_Status__c' }
];

export default class PropertyList extends LightningElement {

    columns = columns;

    @track properties = [];

    pageSize = 25;
    pageNumber = 1;
    totalPages = 1;

    minPrice;
    maxPrice;
    availabilityStatus;
    furnishingStatus;

    isLoading = false;

    availabilityOptions = [
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' }
    ];

    furnishingOptions = [
        { label: 'Furnished', value: 'Furnished' },
        { label: 'Semi-Furnished', value: 'Semi-Furnished' },
        { label: 'Unfurnished', value: 'Unfurnished' }
    ];

    connectedCallback() {
        this.loadProperties();
    }

    async loadProperties() {

        this.isLoading = true;

        try {

            this.properties = await getProperties({
                pageSize: this.pageSize,
                pageNumber: this.pageNumber,
                minPrice: this.minPrice,
                maxPrice: this.maxPrice,
                availabilityStatus: this.availabilityStatus,
                furnishingStatus: this.furnishingStatus
            });

            let totalRecords = await getPropertyCount({
                minPrice: this.minPrice,
                maxPrice: this.maxPrice,
                availabilityStatus: this.availabilityStatus,
                furnishingStatus: this.furnishingStatus
            });

            this.totalPages = Math.ceil(totalRecords / this.pageSize);

        } catch(error) {

            console.error(error);

        }

        this.isLoading = false;
    }

    handleMinPrice(event) {
        this.minPrice = event.target.value;
    }

    handleMaxPrice(event) {
        this.maxPrice = event.target.value;
    }

    handleAvailability(event) {
        this.availabilityStatus = event.target.value;
    }

    handleFurnishing(event) {
        this.furnishingStatus = event.target.value;
    }

    handlePrevious() {

        if(this.pageNumber > 1) {

            this.pageNumber--;
            this.loadProperties();
        }
    }

    handleNext() {

        if(this.pageNumber < this.totalPages) {

            this.pageNumber++;
            this.loadProperties();
        }
    }

    get disablePrevious() {
        return this.pageNumber === 1;
    }

    get disableNext() {
        return this.pageNumber === this.totalPages;
    }
}