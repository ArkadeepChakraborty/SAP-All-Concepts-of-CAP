using MyService as service from '../../srv/cat-service';
annotate service.Room with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'RoomNumber',
                Value : RoomNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'RoomType',
                Value : RoomType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Price',
                Value : Price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : Status,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Roomnumber}',
            Value : RoomNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Roomtype}',
            Value : RoomType,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Price}',
            Value : Price,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Status}',
            Value : Status,
        },
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'ID',
        },
    ],
    UI.SelectionFields : [
        RoomType,
        Status,
    ],
);

annotate service.Room with {
    RoomType @(
        Common.Label : '{i18n>Roomtype}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Room',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : RoomType,
                    ValueListProperty : 'RoomType',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'RoomNumber',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : RoomNumber,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Room with {
    Status @(
        Common.Label : '{i18n>Status}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Room',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Status,
                    ValueListProperty : 'Status',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'RoomNumber',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : RoomType,
    )
};

