views
gtIgnoredCasesFor: aView
	<gtClassView>
	self isAbstract ifTrue: [ ^ aView empty ].

	^ aView forward
		title: 'Ignored';
		priority: 25;
		object: [ self new ];
		view: #gtIgnoredCasesFor: