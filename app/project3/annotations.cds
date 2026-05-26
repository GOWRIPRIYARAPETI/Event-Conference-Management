using EventService as service from '../../srv/event-service';
 
annotate service.EventCapacityAnalytics with @(
 
    UI.Chart #CapacityChart: {
        $Type: 'UI.ChartDefinitionType',
 
        ChartType: #Column,
 
        DynamicMeasures: [
            '@Analytics.AggregatedProperty#RegisteredCount',
            '@Analytics.AggregatedProperty#AvailableCount'
        ],
 
        Dimensions: [
            status
        ],
 
        MeasureAttributes: [
            {
                $Type: 'UI.ChartMeasureAttributeType',
                DynamicMeasure: '@Analytics.AggregatedProperty#RegisteredCount',
                Role: #Axis1
            },
            {
                $Type: 'UI.ChartMeasureAttributeType',
                DynamicMeasure: '@Analytics.AggregatedProperty#AvailableCount',
                Role: #Axis1
            }
        ],
 
        DimensionAttributes: [
            {
                $Type: 'UI.ChartDimensionAttributeType',
                Dimension: status,
                Role: #Category
            }
        ]
    },
 
    UI.PresentationVariant #Default: {
        Visualizations: [
            '@UI.Chart#CapacityChart',
            '@UI.LineItem'
        ]
    },
 
    UI.SelectionPresentationVariant #Default: {
        PresentationVariant: '@UI.PresentationVariant#Default'
    },
 
    UI.SelectionFields: [
        status
    ],
 
    UI.LineItem: [
        {
            Value: status,
            Label: 'Event Status'
        },
        {
            Value: currentRegistrations,
            Label: 'Registered'
        },
        {
            Value: availableCapacity,
            Label: 'Available Capacity'
        }
    ]
);