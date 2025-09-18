CS 262 - Lab04

This lab is based on https://cs.calvin.edu/courses/cs/262/kvlinden/04analysis/lab.html

Realized I uploaded the wrong file for this lab and updated it with the correct files

1) In React Native, the construct used to implement separate pages of an application is the Stack Navigator

2) The React Navigation concept analogous to a URL on the web is the route name

3) It cannot be simplified because "onPress" expects a function to be executed when the component is pressed. If you simplify it, it would be interpreted as a function call, potentially causing navigation to occur as soon as the component is rendered, rather than in response to a press event

4) The hard-coded movie list is presented on the homepage by mapping through an array of movie objects and rendering their titles as clickable elements

5) The details screen receives parameters passed from the homepage, which includes information about a specific movie, like title and description. These parameters are used to dynamically populate the content on the details screen, which provides a detailed view of the selected movie
