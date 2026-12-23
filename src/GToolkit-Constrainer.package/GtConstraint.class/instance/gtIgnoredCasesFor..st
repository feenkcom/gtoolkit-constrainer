views
gtIgnoredCasesFor: aView
	<gtView>
	^ aView columnedList
		title: 'Ignored';
		priority: 30;
		items: [ self ignoredCases asArray ];
		column: 'Case' text: [ :each | each key gtDisplayText ];
		column: 'Ignored by'
			text: [ :each | each value ]
			width: 250;
		send: [ :each | each key ];
		actionUpdateButton