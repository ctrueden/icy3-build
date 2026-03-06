- ## Building Icy v3 dev branch
	- ### Install parent POM
		- Clone `git@gitlab.pasteur.fr:bia/icy/parent-pom-base -b icy-3.0.0`
		- `mvn install` will fail for two reasons:
			- `org.bioimageanalysis.icy.maven3:extension-properties-plugin` plugin configuration
			  logseq.order-list-type:: number
			- `org.bioimageanalysis.icy:icy-kernel` in the active-by-default `plugin` profile
			  logseq.order-list-type:: number
		- Comment out the two problematic blocks, then `mvn install` the parent POM
	- ### Clone and build icy
		- Clone `git@gitlab.pasteur.fr:bia/icy/icy -b icy-3.0.0`
		-
		  > Could not collect dependencies for project org.bioimageanalysis.icy:icy-kernel:jar:3.0.0-a.5  
		  [ERROR] Failed to read artifact descriptor for org.bioimageanalysis.icy:icy-apache-commons:jar:1.0.0-a.5  
		  [ERROR] 	Caused by: The following artifacts could not be resolved: org.bioimageanalysis.icy:icy-apache-commons:pom:1.0.0-a.5 (absent): Could not transfer artifact org.bioimageanalysis.icy:icy-apache-commons:pom:1.0.0-a.5 from/to icy (https://nexus-icy.pasteur.cloud/repository/icy/): PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target  
		- ### Instructions from Thomas
			- Here is the steps to compile the basics of Icy :
			- Clone these repos, change [branch], then run maven with specific (profile), in this order:
			  logseq.order-list-type:: number
				- [https://gitlab.pasteur.fr/bia/icy/parent-pom-base](https://gitlab.pasteur.fr/bia/icy/parent-pom-base) [icy-3.0.0] (mvn -P kernel)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-apache-commons](https://gitlab.pasteur.fr/bia/icy/libraries/icy-apache-commons) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-apache-http](https://gitlab.pasteur.fr/bia/icy/libraries/icy-apache-http) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-poi](https://gitlab.pasteur.fr/bia/icy/libraries/icy-poi) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-batik](https://gitlab.pasteur.fr/bia/icy/libraries/icy-batik) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-jai](https://gitlab.pasteur.fr/bia/icy/libraries/icy-jai) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-log4j](https://gitlab.pasteur.fr/bia/icy/libraries/icy-log4j) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-snakeyaml](https://gitlab.pasteur.fr/bia/icy/libraries/icy-snakeyaml) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-ehcache](https://gitlab.pasteur.fr/bia/icy/libraries/icy-ehcache) [main](http://mvn%20-p%20library/)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-flatlaf](https://gitlab.pasteur.fr/bia/icy/libraries/icy-flatlaf) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-bioformats](https://gitlab.pasteur.fr/bia/icy/libraries/icy-bioformats) [icy-3.0.0] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-jogamp](https://gitlab.pasteur.fr/bia/icy/libraries/icy-jogamp) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-macos-arm64](https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-macos-arm64) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-macos-x64](https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-macos-x64) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-linux-x64](https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-linux-x64) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-windows-x64](https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-windows-x64) [main](http://mvn%20-p%20library/)
				- [https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-all](https://gitlab.pasteur.fr/bia/icy/libraries/icy-vtk-all) [main] (mvn -P library)
				- [https://gitlab.pasteur.fr/bia/icy/icy](https://gitlab.pasteur.fr/bia/icy/icy) [icy-3.0.0] (mvn -P kernel)
				- [https://gitlab.pasteur.fr/bia/icy/extensions/kernel-extensions](https://gitlab.pasteur.fr/bia/icy/extensions/kernel-extensions) [main] (mvn)
				- [https://gitlab.pasteur.fr/bia/icy/extensions/ezplug](https://gitlab.pasteur.fr/bia/icy/extensions/ezplug) [icy-3.0.0] (mvn)
				- [https://gitlab.pasteur.fr/bia/icy/extensions/protocols](https://gitlab.pasteur.fr/bia/icy/extensions/protocols) [icy-3.0.0] (mvn)
			- You will need to move the three extensions (kernel-extension, earplug and protocols) inside the user home .icy folder (Icy v3 does not support installing extensions right now, so you need to do it manually) the steps are :
			  logseq.order-list-type:: number
				- create the .icy folder in your home directory
				- create these folders inside .icy : extensions/org/bioimageanalysis/icy/
				- copy kernel-extension.jar, earplug.jar and protocols.jar from their target folder to the recently created folder
				- create this file : ~/.icy/extensions/extensions.yaml
				- open it and write one line for each extension like that (with dashes at the beginning of each line):
					- path: `org/bioimageanalysis/icy/kernel-extension.jar`
					- path: `org/bioimageanalysis/icy/ezplug.jar`
					- path: `org/bioimageanalysis/icy/protocols.jar`
			- then you can run the icy.jar (located in the ./build/icy/ inside the cloned repo) with just `-Xms` and `-Xmx` args
			- If you want to test VTK 3D viewer, I need to give my external drive that contains all the dll, so and dylib that I have pre-compiled.
			  You just need to unzip them, and copy them inside `~/.icy/libraries/vtk/`
