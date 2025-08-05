sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'vendors/test/integration/FirstJourney',
		'vendors/test/integration/pages/VendorsList',
		'vendors/test/integration/pages/VendorsObjectPage'
    ],
    function(JourneyRunner, opaJourney, VendorsList, VendorsObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('vendors') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheVendorsList: VendorsList,
					onTheVendorsObjectPage: VendorsObjectPage
                }
            },
            opaJourney.run
        );
    }
);