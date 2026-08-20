sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"roomui/test/integration/pages/RoomList.gen",
	"roomui/test/integration/pages/RoomObjectPage.gen"
], function (JourneyRunner, RoomListGenerated, RoomObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('roomui') + '/test/flp.html#app-preview',
        pages: {
			onTheRoomListGenerated: RoomListGenerated,
			onTheRoomObjectPageGenerated: RoomObjectPageGenerated
        },
        async: true
    });

    return runner;
});

