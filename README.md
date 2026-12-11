# John Paul C. De Jesus
# 2024-1007822
# INF241

Laboratory 0: Discussion

While flutter was already pre-installed in the NU lab computer. The version was already outdated and flutter doctor detected one problem.  I just followed some of the instructions provided in the flutter doctor cli and updated and downloaded the required dependencies. I also had to  download and accept android licenses through flutter doctor –-android-licenses.  We were also taught that it is in our best interest to do best  practice of uploading your base files to git up and just update files and changes through git commit changes whenever something is changed. 
 
Otherwise, setting up a repository on GitHub was pretty much straightforward because of the provided instructions. 


Laboratory 1: Discussion

I added an optional image to newsfeed_card.dart using the hasImage property. When it is true, the card displays the image; when false, no image is shown. This lets each newsfeed post control whether it includes a photo. 

Laboratory 2: Discussion

Following my professor’s recommendation, I documented the app’s initial appearance so I could compare it with the updated version. I added a notifications screen with 20 feed-based notifications, fixed its navigation and text layout, enabled individual image assets for posts, added a Profile tab, made the AppBar title dynamic, renamed the app FriendLoop, and updated the color palette. 

Laboratory 3: Discussion

I integrated reusable widgets such as PostCard and CustomButton into the Profile screen, and reused the newsfeed data so my profile posts match the posts shown in the feed. I also used GridView for the Photos tab and added my work, education, and relationship details to the About tab. One challenge was that some widget parameters and imports did not match the existing code; I resolved this by aligning the screen with the widgets’ actual APIs. I also added support for asset and network images, with appropriate fallbacks for empty or failed image sources, while hiding the image area when a post has no picture.

Laboratory 4: Discussion

Added a new details_screen.dart and revised the code from notification.dart to use CustomInformation instead, then added the three enhancements, which were to make the PostCard clickable, revise my notification icon as an image, and lastly make the number of likes toggleable for like and unlike for posts whether they're from the newsfeed or from the notification and details screens.