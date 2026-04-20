//import * as vars from './bin/src/bench/scripts/commVars.js';

export function run () {    
    console.log("Start script 'su25_launchScript.js'");
    console.log("agents :");
    for(const i in agents){
        let item = agents[i];
        console.log("    ",item.id,'-',item.ipString,':',item.port);        
        item.connectAgent();
        if(item.waitForConnected(-1) != true) {
            console.log("Agent",item.id,"not connected!");
            return ;
        }
    }
    console.log("applications :");
    for(const i in applications){
        let item = applications[i];
        console.log("    ",item.id,"-",item.fileName,":",item.workingDirectory,":",item.viewPath);
    }

	let pc = agents["su25"];
    pc.splash(true);
    let qServer = applications["qServer"	],
		GUI		= applications["GUI"   ];
			
    pc.start (qServer ); pc.waitAppStarted (qServer	    , 5000);
	
    while(!qubit_client.connected) {
		console.log("Try 'applauncher' connect to server ... ",qubit_client.connected);
        qubit_client.connectToServer("applauncher");    
        engine.wait(1000);
    }	
	console.log("Result of connect 'applauncher' = ",qubit_client.connected);	
	
//	vars.Init(); // Инициализация параметров qubit
			
    pc.start (GUI     ); pc.waitAppStarted (GUI	    	, 5000); 			

	//engine.wait(1000);	
    //[   
      //  applications["qShm"      ]
   // ].forEach((item)=>pc.start(item));

	engine.wait(1000);
	pc.splash(false);
	let closeAll = qubit.getData("gui_control_SwitchOff");    


	//pc.start(applications["launcher.exit"]);
    console.log("End script 'su25_launchScript.js'");
}