private
printFailureFor: aConcern withStatus: aConcernStatus
	resultsStream
		tab;
		tab;
		nextPutAll: '<failure type="ConstraintFailure" message="';
		nextPutAll: (self
				encodeAttribute: (self failureMessageFor: aConcern issues: aConcernStatus issues));
		nextPutAll: '">';
		lf;
		nextPutAll: (self
				encode: ((String with: Character cr)
						join: (aConcernStatus issues collect: #gtDisplayString)));
		nextPutAll: '</failure>';
		lf