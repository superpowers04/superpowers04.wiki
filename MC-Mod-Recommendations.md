[[ < Previous - Why I Recommend Prism Launcher ]](MC-Why-I-Recommend-Prism-Launcher)
<!-- NAME: Mod Recommendations -->

# Which modloader to use?
I'd go by what you're expecting out of it
* If you're on 1.13.2 or below, you probably want Forge since Fabric has far less support on older versions
* If you're going for performance, use Fabric, the most performance mods are available for it, it's lighter weight and isn't as strict on the server having the same mods as the player usually
* If you want a ton of content mods, use NeoForge on 1.20.2 and above or Forge on 1.20.1 and below. Forge usually doesn't get as many performance mods and might not run as well but it has plenty of content mods


Ultimately it comes down to which mods you want to use. Some mods only work on Fabric, some on (Neo)Forge and some of them work using Syntra connector on (Neo)Forge.

<a name="vulkanmod"></a>
# Vulkan with VulkanMod  <!-- hname: VulkanMod hlink: vulkanmod -->

Minecraft(As of 1.21.10) mostly relies on OpenGL, OpenGL doesn't provide the best performance with modern hardware.<br>
[VulkanMod](https://modrinth.com/mod/vulkanmod) is a mod that rewrites Minecraft's rendering to use Vulkan instead of OpenGL. This can net a MASSIVE improvement in FPS on newer hardware. [BUT a lot of mods will NOT support Vulkan](https://github.com/xCollateral/VulkanMod/wiki/Incompatible-mods), shaders are not compatible as they're OpenGL specific, and older graphics cards lack Vulkan support.<br>
Sodium, Embeddium and anything that interacts with them are NOT compatible with VulkanMod since Sodium expects the game to use OpenGL, NOT Vulkan.
I'd recommend trying vulkan mod FIRST to see if it even gains you a performance boost, and if you decide to use it, try adding mods in with the knowledge that most of them probably won't work.

# Required(Fabric)
### [Fabric Loader Only](https://fabricmc.net/use/installer/)
Practically required mods for Fabric. 
 * [Fabric API](https://modrinth.com/mod/fabric-api) -- Fabric API, Required for most Fabric mods
 * [Fabric Language Kotlin](https://modrinth.com/mod/fabric-language-kotlin) -- Allows mods to use Kotlin with Fabric, several mods need this
 * [Mod Menu](https://modrinth.com/mod/modmenu) -- Adds an ingame modlist allowing you to edit configs and such
 * [Cloth Config API](https://modrinth.com/mod/cloth-config) -- Some mods use this for providing their config
 * [Yet Another Config Library(YACL)](https://modrinth.com/mod/yacl) -- Some mods use this for providing their config

# Base Performance Mods
Mods that help with performance. I'd recommend having all of these. This is the only section I'll provide forge Alternatives for since I don't really use forge. Sorry
 * #### All loaders(Fabric, Neoforge and Forge)
   * [Modern Fix](https://modrinth.com/mod/modernfix) -- Applies a bunch of client-sided fixes and helps with performance
   * [Memory Leak Fix](https://modrinth.com/mod/memoryleakfix) -- Fixes some memory leaks
   * [More Culling](https://modrinth.com/mod/moreculling) -- Adds more options for culling(Prevents things you can't see from taking up rendering time)
   * [Sodium](https://modrinth.com/mod/sodium) -- Optimises Clientside stuff. As of Sodium 6.X, Sodium works on both fabric and forge. But may have incompatibilities on 1.20.1 **Forge**
   * [Embeddium](https://modrinth.com/mod/embeddium) -- A fork of Sodium, it has both Forge and Fabric builds. I personally use this over Sodium because it includes a better menu and some other additions
   * [Sodium Extra](https://modrinth.com/mod/sodium-extra) -- Extra options for sodium(Works with Embeddium on Fabric)
 * #### Fabric
   * [Reeses Sodium Options](https://modrinth.com/mod/reeses-sodium-options)/ -- Allows you to access said options, Only required for Sodium as Embeddium integrates this mod already
   * [Lithium](https://modrinth.com/mod/lithium) -- Optimises Client/Serverside stuff
   * [Indium](https://modrinth.com/mod/indium) -- A mod for sodium that mostly just adds better compatibility, Built into Embeddium
   * [Iris Shaders](https://modrinth.com/mod/iris) -- Shader support. If you're not planning on using shaders, you can skip this
 * #### Neoforge/Forge
   * [Embeddium Extra](https://modrinth.com/mod/embeddium) -- Sodium Extra but for Embeddium
   * [Oculus](https://modrinth.com/mod/oculus) -- Iris but on Forge
   * ~~[Textrues Embeddium Options](https://modrinth.com/mod/textrues-embeddium-options) -- Allows you to access the extra options. Forge alternative to Reeses Sodium Options~~ - This is now included in embeddium



# Extra Performance Stuff
Mods that can help with performance but might have incompatibilities or whatever. These are mostly optional 
 * [Performance mods from someaddon on CurseForge](https://www.curseforge.com/members/someaddon/projects) -- As much as I'm trying to avoid linking to mods on CurseForge, someaddon has some amazing optimization mods for both client and server. I personally use these mods on my own modpacks as often as I can, they usually don't break anything. Below are the ones I use all of the time
	* [Fast Async World Save[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/fast-async-world-save-forge-fabric)
	* [Smooth Chunk Save[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/smooth-chunk-save)
	* [Structure Essentials[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/structure-essentials-forge-fabric)
	* [Connectivity[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/connectivity)
	* [Better Chunk Loading[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/better-chunk-loading-forge-fabric)
	* [Recipe Essentials[Forge/Fabric]](https://www.curseforge.com/minecraft/mc-mods/recipe-essentials-forge-fabric)
	* Better Fps - Render Distance [FORGE](https://www.curseforge.com/minecraft/mc-mods/better-fps-render-distance) / [FABRIC](https://www.curseforge.com/minecraft/mc-mods/better-fps-render-distance-fabric)
 * [Spark](https://modrinth.com/mod/spark) -- While not explicitly a performance mod, it has a profiler that can be used to figure out what mods are causing lag
 * [NoMenuBlur](https://modrinth.com/mod/nomenublur) -- Disables the blur on some of the menus and adds configuration options for said menus in 1.21+
 * [Immediately Fast](https://modrinth.com/mod/immediatelyfast) -- This mod can help with FPS, supposedly it has incompatibilities with some mods since it does a lot for rendering. I personally haven't seen any mods have incompatibilities with this mod though
 * [Ferrite Core](https://modrinth.com/mod/ferrite-core) -- Memory Usage optimisations. I've seen a few mods that don't work with this and I've had instances of this mod crashing modpacks
 * [Krypton](https://modrinth.com/mod/krypton)(Fabric) -- Optimises networking stuff, has some incompatibilities with stuff like viafabric(i.e the game will outright crash telling you they're incompatible) 
 * [Dash Loader](https://modrinth.com/mod/dashloader) -- Makes the game load really really fast. However some mods are incompatible with this
 * [Noisium](https://modrinth.com/mod/noisium) -- Optimises world generation
 * [Distant Horizons](https://modrinth.com/mod/distanthorizons) -- Allows you to see far past your render distance without causing lag. However this mod only works with some setups and is very very buggy(From personal experience, I've encountered a bunch of memory leaks and out-right system crashes due to DH requiring too much memory when I have 16 gigs of ram, and only the game running with Discord in the background)
 * [Bobby](https://modrinth.com/mod/bobby) -- Allows for render distances greater than the server's view-distance setting by caching chunks and using the cache. In some ways, this could theroetically help with network issues
 * [Raknetify](https://modrinth.com/plugin/raknetify)(Fabric/Spigot) -- A mod/plugin that allows you to join servers with the mod via raknet. This can supposedly help with network instability but I've never tried it
 * [Not Enough Recipe Book(Required on server and Client and EMI+JEI recommended)](https://modrinth.com/mod/nerb) -- A mod that removes the recipe book from the game, the game stores ALL of your recipes in your NBT which can cause network lag and Minecraft isn't exactly optimised at handling recipes either. Note that if you still want recipes you'll need EMI or JEI
 * [EMI, Only really gives performance if using with the above](https://modrinth.com/mod/emi) -- EMI is basically Not Enough Items ported to modern versions of Minecraft. For better mod compatibility, you'll probably also want [Just Enough Items](https://modrinth.com/mod/jei), While they technically do the same thing, EMI has more customization options and (in my experience) is lighter than JEI. EMI will basically use JEI to support more mods without actually using JEI if that makes sense

# OptiFine features
OptiFine features ported over to Sodium and Iris
 * [Puzzle](https://modrinth.com/mod/puzzle) -- A mod that adds some OptiFine features, an API and some other things
 * [Animatica](https://modrinth.com/mod/animatica) -- Support for OptiFine/MCPatcher's animated textures
 * [Entity Texture Features (ETF)](https://modrinth.com/mod/entitytexturefeatures) -- Support for random textures on entities, and some other things
 * [Entity Model Features (EMF)](https://modrinth.com/mod/entity-model-features) -- Support for OptiFine Custom Entity models(Requires ETF)
 * [CIT Resewn](https://modrinth.com/mod/cit-resewn) -- MCPatcher/OptiFine CIT features(Basically the custom textures depending on item nbt instead of just id)
 * [Zoomify](https://modrinth.com/mod/zoomify) -- A mod that allows you to zoom (Requires YACL)
 * [Lamb Dynamic Lights](https://modrinth.com/mod/lambdynamiclights) -- Dynamic Lighting
 * [Continuity (Fabric/Connector only)](https://modrinth.com/mod/Continuity) -- Connected Textures compatible with OptiFine's format

# Random stuff
Random mods I thought I'd mention because I like using them and think they're cool.<br>
Some of these mods also provide alternatives to the `Recommendations on what to **avoid** using and why` section
 * [Figura](https://modrinth.com/mod/figura/) -- A completely client sided mod that allows you to use custom [BlockBench](https://blockbench.net/) player models that can be scripted with [Lua](https://lua.org). Avatars can be seen by other players that have the mod without the server needing the mod.(Note: I do have a bias for Figura since I've personally made a few commits to the repo and have a fork of it. However I hope that doesn't detract from me recommending it)
 	* As an example, here's 2 gifs of a model I MADE using Blockbench and lua. It even has custom physics and animations(The lag is my gif creator, NOT Figura)<br><img src='https://github.com/superpowers04/superpowers04/blob/main/random_stuff/Figura_example.gif?raw=true' height=300><br><img src='https://github.com/superpowers04/superpowers04/blob/main/random_stuff/Figura_example2.gif?raw=true' height=300>
 * [Customizable Player Models](https://modrinth.com/plugin/custom-player-models) -- A client+server sided mod that allows you to use custom models made using it's built-in model editor. It can be easier to use than Figura but Figura provides more customizablity with it's lua support. CPM and Figura can both be installed at the same time but you should only equip models from one of them 
 * [Ears](https://modrinth.com/mod/ears) - "Ears is a mod that adds ears, snouts, tails, horns, wings, and more to the player.", It uses the blank space in your skin to work [which you can setup using it's manipulator](https://ears.y2k.diy/manipulator/). Meaning as long as your skin is setup correctly, anyone with the mod will see your Ears model. If you'd like a chest, [you can follow this guide](https://gist.github.com/sylv256/a96b2c369e48ba50d9ed4d175033c693)
 * [No Chat Reports](https://modrinth.com/mod/no-chat-reports) -- "This mod strips cryptographic signatures that since 1.19 are attached to every message sent in the chat. Removing them makes it impossible to track and associate your chat messages with your Minecraft and, by extension, Microsoft account." TL;DR: Removes the thing required to allow your chat messages to be reported to Microsoft/Mojang. ***Note, you might need to disable this on some servers***
 * [ViaFabric](https://modrinth.com/mod/viafabric)/[ViaFabricPlus](https://modrinth.com/mod/viafabricplus) -- A mod that allows you to join servers of different versions. Note that this does a lot of packet manipulation and can be seen as cheating or trigger anticheats on some servers like Hypixel. ViaFabric has less support than ViaFabricPlus but is more stable and updates faster in my experience

<a name="multiplayer_hosting"></a>
# Hosting worlds to play with friends <!-- hname: Hosting worlds to play with friends hlink: multiplayer_hosting -->
A lot of people use Essential for this, but you can refer to [Recommendations On What To Avoid > Essential](MC-Recommendations-On-What-To-Avoid#essential) for reasons why I advise against it.<br>
You can find some alternatives below:
 * [E4MC](https://modrinth.com/mod/e4mc) -- Replacement for Essential's multiplayer. It's serversided and far more lightweight
 * [World Host](https://modrinth.com/mod/world-host) -- Replacement for Essential's multiplayer. It can be used either serversided or both ends can use it with a friends list system (Note: I haven't tested this mod myself)
 * [Custom Lan](https://modrinth.com/mod/custom-lan) -- A mod that adds a bunch of options for hosting a world. It supports tunnelling (Note: I haven't tested this mod myself)
 * [LAN World Plug-n-Play](https://modrinth.com/mod/mcwifipnp) -- A mod that automatically port-forwards your lan world using UPnP (Note: I haven't tested this mod myself)
 * [Playit.gg](https://playit.gg/) -- While not a mod, you can publish a singleplayer world/server to port 25565 and use this with a singleplayer world/lan server (Note: I haven't tested this program myself)
 * [ngrok](https://ngrok.com/) -- While not a mod, you can publish a singleplayer world/server to port 25565 and use this with a singleplayer world/lan server