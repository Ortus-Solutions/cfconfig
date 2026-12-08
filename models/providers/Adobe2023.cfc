/**
*********************************************************************************
* Copyright Since 2017 CommandBox by Ortus Solutions, Corp
* www.ortussolutions.com
********************************************************************************
* @author Brad Wood
*
* I represent the behavior of reading and writing CF engine config in the format compatible with an Adobe 2016.x server
* I extend the BaseConfig class, which represents the data itself.
*/
component accessors=true extends='cfconfig-services.models.BaseAdobe' {

	/**
	* Constructor
	*/
	function init() {
		super.init();

		setRuntimeConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-runtime.xml' ) );
		setClientStoreConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-clientstore.xml' ) );
		setWatchConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-watch.xml' ) );
		setMailConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-mail.xml' ) );
		setDatasourceConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-datasource.xml' ) );
		setSecurityConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-security.xml' ) );
		setDebugConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2016/neo-debug.xml' ) );
		setSchedulerConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-cron.xml' ) );
		setEventGatewayConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-event.xml' ) );
		setWebsocketConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-websocket.xml' ) );
		setSeedPropertiesPath( '/lib/seed.properties' );
		setLicensePropertiesTemplate( expandPath( '/cfconfig-services/resources/adobe2023/license.properties' ) );
		setJettyConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/jetty.xml' ) );
		setDotNetConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-dotnet.xml' ) );
		setLoggingConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-logging.xml' ) );
		setUpdateConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo_updates.xml' ) );
		setDocumentConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-document.xml' ) );
		setGraphConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-graphing.xml' ) );
		setCloudConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-cloud-config.xml' ) );
		setCloudCredTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-cloudcredential.xml' ) );
		setSAMLTemplate( expandPath( '/cfconfig-services/resources/adobe2023/neo-saml.xml' ) );
		setPathFilterConfigTemplate( expandPath( '/cfconfig-services/resources/adobe2023/pathfilter.json' ) );
		setSupportsMultiCloud( true );

		setVersion( '2023' );

		return this;
	}

	function read( string CFHomePath ) {
		super.read( argumentCollection=arguments );
		var configFilePath = reReplace( getCFHomePath(), '[\\/]+$', '', 'all' ) & '/lib/security-settings.json';
		if( fileExists( configFilePath ) ) {
			setSecuritySettings( deserializeJSON( fileRead( configFilePath ) ) );
		}
		return this;
	}

	function write( string CFHomePath, pauseTasks=false ) {
		var hasSecuritySettings = !isNull( getSecuritySettings() );
		if( hasSecuritySettings ) {
			// The shared writer's system-setting expansion converts nested JSON scalars to strings.
			var securitySettings = duplicate( getSecuritySettings() );
		}
		try {
			super.write( argumentCollection=arguments );
		} finally {
			if( hasSecuritySettings ) {
				setSecuritySettings( securitySettings );
			}
		}
		if( hasSecuritySettings ) {
			var configFilePath = reReplace( getCFHomePath(), '[\\/]+$', '', 'all' ) & '/lib/security-settings.json';
			fileWrite( configFilePath, getJSONPrettyPrint().formatJson( serializeJSON( securitySettings ) ) );
		}
		return this;
	}

}