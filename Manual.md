**PunyInform version 1.0 (beta 1)**

_An Inform library for writing small and fast text adventures._

_21 May 2020_

Code example

**TABLE OF CONTENTS**

* [Introduction](#Introduction)
* [Comparison with the Inform Standard Library](#Comparison-with-the-Inform-Standard-Library)
  * [Getting Started](#Getting-Started)
  * [Library Messages and Customization](#Library-Messages-and-Customization)
  * [Direction Handling](#Direction-Handling)
  * [Darkness](#Darkness)
  * [Scoring](#Scoring)
  * [Parser](#Parser)
* [Programming Advice](#Programming-Advice)
  * [Limitations for z3](#Limitations-for-z3)
* [List of Routines](#List-of-Routines)
  * [Library Routines](#Library-Routines)
  * [Library Entry Routines](#Library-Entry-Routines)
  * [Additional Public Routines](#Additional-Public-Routines)
  * [PunyInform Public Routines](#PunyInform-Public-Routines)
* [Library extensions](#Library-extensions)
  * [flags](#flags)
  * [cheap_scenery](#cheap_scenery)
* [Library Properties](#Library-Properties)
* [Library Variables](#Library-Variables)
* [Library Attributes](#Library-Attributes)
* [Library Constants](#Library-Constants)
* [TODO](#TODO)

<!--
<details>
<summary>Introduction</summary>
-->

# Introduction

PunyInform is a library written in Inform which allows people to create text adventures/interactive fiction using the Z-machine virtual machine.

The main goal of PunyInform is to allow for games which are fast and have a small memory footprint. This should make the games run well on older architectures, such as the 8 bit computers of the 1980s. Our main target is to make it suitable for games on the Commodore 64 using Ozmoo (https://github.com/johanberntsson/ozmoo)

PunyInform is based on the Inform 6 standard library, developed by Graham Nelson. In this document DM4 refers to the _Inform_ _Designer's Manual, version 4_, which is availble online at: [http://www.inform-fiction.org/manual/html/index.html](http://www.inform-fiction.org/manual/html/index.html)

A PunyInform game can be compiled to z3, z5 and z8, but lacks support Glulx. To compile games using PunyInform, we recommend the official Inform 6 compiler maintained by David Kinder, at [https://github.com/DavidKinder/Inform6](https://github.com/DavidKinder/Inform6) . We are using version 6.33 for all development work. Newer versions are highly likely to work fine as well.

<!--
</details>
<details>
<summary>Comparison with the Inform Standard Library</summary>
-->

# Comparison with the Inform Standard Library

A game written in PunyInform is very similar to a game written with the Inform standard library with the exception of which files to include and where to place code that customize the library. However, there are some major changes that are documented in this section.

## Getting Started

You can use the minimal.inf file, supplied with PunyInform, as a starting point for developing a new game.

The general pattern of a PunyInform game is:

```
    ! define library globals here

    Include "globals.h";

    ! add extension routines and other library customizations here

    Include "puny.h";

    ! add normal game code here

    [Initialise;
    ];
```
The library variables Story,Headline, MAX_SCORE, NUMBER_TASKS, TASKS_PROVIDED, AMUSING_PROVIDED, MAX_CARRIE, and SACK_OBJECT should be defined before including globals.h, if needed. These variables are documented in DM4.

Library customization, such as supplying a library extension point like PrintTask, goes between the globals.h parser.h inclusions.

After the includes you add game code and an initialise routine, as in other Inform games.

## Library Messages and Customization

_Write about PrintMsg(); and RunTimeError_

## Direction Handling

Compass, as described in DM4, is not available in PunyInform. Instead…

## Darkness

No thedarkness object

## Scoring

Scoring works as in DM4 with the exception of the scored attribute, which isn't supported. Because of this the OBJECT_SCORE library variable isn't used.

## Parser

The parser is to a large extent compatible with Inform, for example wn and NextWord are implemented, and noun/second/inp1/inp2/special_number/parsed_number work the same.

General parse routines are supported with the exception of GRP\_REPARSE which isn&#39;t supported. The reason for this is that version 3 games cannot retokenise the input from the reconstructed string.

<!--
</details>
<details>
<summary>Programming Advice</summary>
-->

# Programming Advice

## Limitations for z3

If you want to compile a game to z3 format, this is what you need to keep in mind:

- A game can use no more than 32 attributes and 31 common properties
- When using message passing (like "MyBox.AddWeight(5)" ), no more than one argument may be passed. (In regular Inform, message passing doesn't work at all in z3.)
- Dynamic object creation and deletion can not be used.

<!--
</details>
<details>
<summary>List of Routines</summary>
-->

# List of Routines

PunyInform defines both public and private routines. The private routines are prefixed with an underscore (for example, _ParsePattern) and should not be used by a game developer. The public routines do not have this prefix, and are for general use. Most of the public routines are same, or very similar, to corresponding routines in DM4, but PunyInform also offers a few extra routines not available in Inform. All public routines are listed below in this section.

## Library Routines

These library routines are supported by PunyInform, as described in DM4.

| **Library Routine** | **Comment** |
| --- | --- |
| CommonAncestor | |
| DrawStatusLine | Not available in version 3 games |
| IndirectlyContains | |
| InScope | |
| LoopOverScope | |
| NextWord | |
| NextWordStopped | |
| NumberWord | |
| ObjectIsUntouchable | |
| PlayerTo | |
| ParseToken | |
| PlaceInScope | |
| PronounNotice | |
| ScopeWithin | |
| TestScope | |
| TryNumber | |
| WordAddress | |
| WordLength | |
| YesOrNo | |

## Library Entry Routines

This library entry routines are supported by PunyInform, as described in the DM4.

| **Entry Routine** | **Comment** |
| --- | --- |
| AfterLife | |
| AfterPrompt | |
| Amusing | |
| BeforeParsing | |
| DarkToDark | |
| DeathMessage | |
| GamePostRoutine | |
| GamePreRoutine | |
| InScope | The et\_flag isn&#39;t supported. |
| LookRoutine | |
| NewRoom | |
| ParseNumber | |
| PrintTaskName | |
| PrintVerb | |
| TimePasses | |
| UnknownVerb | |

These library entry routines are not supported

| **Entry Routine** | **Comment** |
| --- | --- |
| ChooseObjects | The parser internals differ too much |
| ParserError | The parser internals differ too much |

## Additional Public Routines

| **Routine Name** | **Comment** |
| --- | --- |
| PrintOrRun | |
| RunRoutines | |
| CTheyreorThats | |
| ItorThem | Print directive |
| IsOrAre | Print directive |

## PunyInform Public Routines

| **Routine Name** | **Comment** |
| --- | --- |
| OnOff | Print directive |
| ObjectIsInvisible | Similar to ObjectIsUntouchalbe (DM4) |
| PrintMsg | |
| RunTimeError | |

<!--
</details>
<details>
<summary>Library Extensions</summary>
-->

# Library extensions

## flags

Flags is a mechanism for keeping track of story progression that is available as part of PunyInform. If you choose to use flags, four procedures with a total size of about 165 bytes are added to the story file. Also, an eight byte array is added to dynamic memory, plus one byte for every eight flags. All in all this is a very efficient way of keeping track of progress.

If you want to use flags, after including globals.h, set the constant FLAG_COUNT to the number of flags you need, and then include ext_flags.h.

You then specify a constant for each flag, like this:

```
    Constant F_FED_PARROT 0; ! Has the parrot been fed?
    Constant F_TICKET_OK 1; ! Has Hildegard booked her plane tickets?
    Constant F_SAVED_CAT 2; ! Has the player saved the cat in the tree?
```

You get the idea – you give each flag a symbolic name so it's somewhat obvious what it does. Note that the first flag is flag #0, not flag #1.

Setting a flag on or off means calling the routing SetFlag(flag#) or ClearFlag(flag#)

To indicate that the player has saved the cat, call SetFlag(F_SAVED_CAT), and to turn off that flag, call ClearFlag(F_SAVED_CAT).

Testing a flag is accomplished by calling FlagIsSet or FlagIsClear. So if you have a piece of code that should only be run if the parrot has been fed, you would enclose it in an
if(FlagIsSet(F_FED_PARROT)) { ... }; statement.

Naturally, you can test if a flag is clear by calling FlagIsClear instead.

## cheap_scenery

This library extension provides a way to implement simple scenery objects which can only be examined, using just a single object for the entire game. This helps keep both the object count and the dynamic memory usage down. For z3 games, which can only hold a total of 255 objects, this is even more important. To use it, include ext_cheap_scenery.h after globals.h. Then add a property called cheap_scenery to the locations where you want to add cheap scenery objects. You can add up to ten cheap scenery objects to one location in this way. For each scenery object, specify, in this order, one adjective, one noun, and one description string or a routine to print one. Instead of an adjective, you may give a synonym to the noun. If no adjective or synonym is needed, use the value 1 in that position.

Note: If you want to use this library extension is a Z-code version 3 game, you must NOT declare cheap_scenery as a common property, or it will only be able to hold one scenery object instead of ten. For z5 and z8, you can declare it as a common property if you like, or let it be an individual property.

If you want to use the same description for a scenery object in several locations, declare a constant to hold that string, and refer to the constant in each location.

Before including this extension, you can also define a string or routine called SceneryReply. If you do, it will be used whenever the player does something to a scenery object other than examining it. If it is a string, it is printed. If it is a routine it is called. If the routine prints something, it should return true, otherwise false.

Example usage:

```
[SceneryReply;
Push:
    "Now how would you do that?";
default:
    rfalse;
];

Include "ext_cheap_scenery.h";

Constant SCN_WATER = "The water is so beautiful this time of year, all clear and glittering.";

[SCN\_SUN;
   deadflag = 1;
   "As you stare right into the sun, you feel a burning sensation in your eyes.
   After a while, all goes black. With no eyesight, you have little hope of
   completing your investigations.";
];

Object RiverBank "River Bank"
    with
        description "The river is quite wide here. The sun reflects in the blue water, the birds are
                     flying high up above.",
        cheap\_scenery
            'blue' 'water' SCN_WATER
            'bird' 'birds' "They seem so careless."
            1 'sun' SCN\_SUN,
    has light;
```

<!--
</details>
<details>
<summary>Library Properties</summary>
-->

# Library Properties

A property can be used to store a 16-bit value, or an array of values. In z5, a property array can hold up to 32 values. In z3, a property array can only hold 4 values if it is in a common property but 32 values if it is in an individual property.

If a property is declared as additive, the values for an object are concatenated with the values of its class, if any, and put into an array.

A property can either be common or individual. Common properties are a little faster to access and use a little less memory than individual properties. A game can use a maximum of 62 common properties. The value of a common property can always be read, but it can only be written if it has been included in the object declaration. If you don't include it, there is no memory allocated to store a value. If you read the value of such a property, you just get the default value (typically 0).

A common property is created by declaring it with

Property _propertyname_;

To access a property, you write object._propertyname_, like this:

Dog.description = &quot;The dog looks sleepy.&quot;;

To check if an object has a value for a property (to see if it can be written if it is a common property or to see if it can be read or written if it is an individual property, use _provides_:

If(Dog provides description) …

These are the properties defined by the library:

| **Property** | **Comment** |
| --- | --- |
| add\_to\_scope | |
| after | |
| article | |
| before | |
| cant\_go | |
| capacity | |
| d\_to | |
| daemon | |
| describe | |
| description | |
| door\_dir | |
| e\_to | |
| found\_in | |
| grammar | |
| in\_to | |
| initial | |
| inside\_description | |
| invent | |
| life | |
| list\_together | |
| n\_to | |
| name | |
| ne\_to | |
| number | |
| nw\_to | |
| orders | |
| out\_to | |
| parse\_name | |
| plural | |
| react\_after | |
| s\_to | |
| se\_to | |
| short\_name\_indef | |
| short\_name | |
| sw\_to | |
| time\_left | |
| u\_to | |
| w\_to | |
| when\_closed | |
| when\_open | |
| with\_key | |

<!--
</details>
<details>
<summary>Library Variables</summary>
-->

# Library Variables

These variables are the same as in DM4.

| **Variable** | **Comment** |
| --- | --- |
| action | |
| actor | |
| articles | |
| consult\_from | |
| consult\_words | |
| deadflag | |
| herobj | |
| himobj | |
| inp1 | |
| inp2 | |
| itobj | |
| keep\_silent | |
| location | |
| lookmode | |
| parsed\_number | |
| parser\_action | |
| scope\_stage | |
| score | |
| second | |
| special\_number | |
| verb\_word | |
| verb\_wordnum | |
| wn | |

These variables are PunyInform only.

| **Variable** | **Comment** |
| --- | --- |
| darkness | |

These variables are used in the Inform standard library and are listed in DM4, but are not used in PunyInform.

| **Variable** | **Comment** |
| --- | --- |
| c\_style | |
| et\_flag | |
| inventory\_stage | |
| listing\_together | |
| lm\_n | |
| lm\_o | |
| notify\_mode | |
| parser\_one | |
| parser\_two | |
| read\_location | |
| scope\_reason | |
| standard\_interpreter | |
| the\_time | |
| vague\_object | |

<!--
</details>
<details>
<summary>Library Attributes</summary>
-->

# Library Attributes

These attributes are the same as in DM4.

| **Attribute** | **Comment** |
| --- | --- |
| absent | |
| animate | |
| clothing | |
| concealed | |
| container | |
| door | |
| edible | |
| enterable | |
| female | |
| general | |
| light | |
| lockable | |
| moved | |
| neuter | |
| on | |
| open | |
| openable | |
| pluralname | |
| proper | |
| scenery | |
| static | |
| supporter | |
| talkable | |
| transparent | |
| visited | |
| workflag | |
| worn | |

These attributes are used in the Inform standard library and are listed in DM4, but are not used in PunyInform.

| **Attribute** | **Comment** |
| --- | --- |
| male | not needed, assumed if not female or neuter |
| scored | |

<!--
</details>
<details>
<summary>Library Constants</summary>
-->

# Library Constants

These constants are the same as in DM4.

| Constant Name | Comment |
| --- | --- |
| AMUSING\_PROVIDED | |
| GPR\_FAIL | |
| GPR\_MULTIPLE | |
| GPR\_NUMBER | |
| GPR\_PREPOSITION | |
| GPR\_REPARSE | |
| Headline | |
| MAX\_CARRIED | |
| MAX\_SCORE | |
| MAX\_TIMERS | |
| NUMBER\_TASKS | |
| SACK\_OBJECT | |
| Story | |
| TASKS\_PROVIDED | |

These attributes are used in the Inform standard library and are listed in DM4, but are not used in PunyInform. Most of them are parser specific for the standard lib, and the PunyInform parser works differently.

| Constant Name | Comment |
| --- | --- |
| ANIMA\_PE | |
| ASKSCOPE\_PE | |
| CANTSEE\_PE | |
| DEATH\_MENTION\_UNDO | |
| EACHTURN\_REASON | |
| ELEMENTARY\_TT | |
| EXCEPT\_PE | |
| ITGONE\_PE | |
| JUNKAFTER\_PE | |
| LOOPOVERSCOPE\_REASON | |
| MMULTI\_PE | |
| MULTI\_PE | |
| NO\_PLACES | |
| NOTHELD\_PE | |
| NOTHING\_PE | |
| NUMBER\_PE | |
| OBJECT\_SCORE | |
| PARSING\_REASON | |
| REACT\_AFTER\_REASON | |
| REACT\_BEFORE\_REASON | |
| ROOM\_SCORE | |
| SCENERY\_PE | |
| SCOPE\_TT | |
| STUCK\_PE | |
| TALKING\_REASON | |
| TESTSCOPE\_REASON | |
| TOOFEW\_PE | |
| TOOLIT\_PE | |
| UPTO\_PE | |
| USE\_MODULES | |
| VAGUE\_PE | |
| VERB\_PE | |

<!--
</details>
<details>
<summary>TODO</summary>
-->

# TODO

---- BELOW IS JUST A TODO – should disappear once the document is finished ---

Design decisions left to document

- If you need more than four names for an object in a z3 game, give it a parse\_name routine.
- Verbs and actions are divided into groups, which can be enabled or disabled with constants:
  - Basic actions which the library knows how to perform (Take, Drop, Go etc) – always enabled
  - Common actions which don&#39;t do anything except display a standard reply – enabled when ACTION\_GROUPS \&gt;= 1
  - Less common actions which don&#39;t do anything except display a standard reply – enabled when ACTION\_GROUPS \&gt;= 2
- All words describing directions are synonyms of the Directions object. Calling Directions.parse\_name() returns the number of words matched and sets selected\_direction\_index to the direction# (or 0 for no direction found) and selected\_direction to the property# used to store that exit in a room (or 0 for no direction found). Whenever a direction has been found in a player command, these properties have already been set. The programmer can print the name of the currently selected direction with print (name) Directions;
- When the player is inside an object, in a z5 game, the library will print the name of the object on the statusline, in definite form (&quot;The box&quot;). In a z3 game, the object name string will be printed as-is, typicall like &quot;box&quot;. This behavior in z3 games is part of the Z-machine specification. If you want a z3 game to print a different name for when the player is inside the object, you can set the object name string to the desired name, and override it with short\_name for all other uses, like this:
Object box &quot;The box&quot;
 with short\_name &quot;box&quot;
 has container openable enterable;
- Property daemon is an alias for property time\_out. This means you can&#39;t have a daemon and a timer on the same object. If you want both, put one of them in another object, possibly a dummy object whose only purpose is to hold the timer/daemon.
- The game author has to define the constant FULL\_DIRECTIONS if they want the game to include the directions NE, SE, SW, NW.
- The Inform standard veneer routine for printing informative messages for all sorts of runtime errors that can occur is replaced with a simpler routine, saving about 1.5 KB. However, the original routine is used when at least one of the constants DEBUG or RUNTIME\_ERRORS is defined.
- Puny, unlike I6 lib, will not figure out when it should be article &quot;an&quot;. You need to specify it using the article property every time it should be &quot;an&quot;.

</details>

