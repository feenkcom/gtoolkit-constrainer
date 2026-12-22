printing
failureMessageFor: aConcern issues: aCollection
	| lines hiddenCount |
	lines := OrderedCollection new.
	aConcern description ifNotEmpty: [ :aDescription | lines add: aDescription ].
	aConcern stakeholder class = GtAnonymousConstraintStakeholder
		ifFalse: [ lines add: 'Stakeholder: ' , aConcern stakeholder asString ].
	lines
		addAll: ((aCollection asOrderedCollection truncateTo: self maxIssuesInFailureMessage)
				collect: #gtDisplayString).
	hiddenCount := aCollection size - self maxIssuesInFailureMessage.
	hiddenCount > 0
		ifTrue: [ lines add: ('... and {1} more' format: {hiddenCount}) ].
	^ (String with: Character lf) join: lines