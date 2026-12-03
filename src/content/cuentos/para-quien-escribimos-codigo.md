---
titulo: "¿Para quién escribimos código?"
subtitulo: "Cómo el código limpio nos ayuda a purgar el karma de desarrollador"
resumen: "Condicionales anidados, sistemas legados y una línea de Java que parece inofensiva: por qué el código limpio es un favor al próximo desarrollador."
fecha: 2024-03-06
original: "https://es.linkedin.com/pulse/para-qui%C3%A9n-escribimos-c%C3%B3digo-c%C3%B3mo-el-limpio-nos-ayuda-luis-bertel-dhvre"
---

Bueno si, la pregunta parece ser tan evidente que es un sinsentido hacerla y la respuesta ya muchos la han pensado, nuestro empleador, el qué paga por el desarrollo. Pero detrás de la respuesta obvia hay un personaje casi anónimo en el trasfondo que es el desarrollador, solo se hace notar cuando las cosas fallan. Si lo tomamos de la forma más simplista, el “dueño del letrero” quiere que las cosas funcionen, pero hay ocasiones en que las cosas funcionan, pero no se ha tenido la prudencia de validar el “cómo”. Ahora ahondaremos en los procesos de desarrollo en especial el concepto de código limpio y por qué nos debe importar aplicarlo por nuestro karma de desarrollador.

Debemos pensar en los pobres desarrolladores que van a dar mantenimiento a nuestro código cuando no estemos, de ahí depende que el proyecto sea un green field o una mud ball. Considero que un proyecto está bien estructurado y está en modo green field cuando un nuevo integrante del equipo de desarrollo es capaz de tomar el código y con pocas revisiones, ve los patrones que le indican como está organizado y enmarcado en un dominio de negocio. ¿Se han preguntado el tiempo en que un nuevo miembro de un equipo adquiere la curva de conocimiento para ser productivo, con un buen planteamiento seguro que va ser mucho menos.?

Quisiera compartir algunas de mis experiencias laborando en el área de desarrollo de software, por lo que más de una vez se me pasa por la cabeza el pensamiento de “estoy pagando un karma de alguna vida pasada”, ¿Quién fui en mi vida pasada? ¿Hitler, Stalin, Pol Pot?... En todo caso hay que limpiar el karma y hacer buen código para que el “pobre cristiano” que le deba dar mantenimiento a nuestro desarrollo no tenga que buscar psicoanalista.

Hace algunos años ingresé a una empresa por medio de tercerización de servicio y mi primera tarea fue dar soporte a un sistema de cálculo de exenciones y cobro de impuestos, el código era una maraña de condicionales anidados, me sentí como Ryu el personaje del juego Street Fighter, por favor vayan a la imagen más abajo, seguro que les va a quedar más claro mi predicamento. No soy un genio y el tiempo que tomó analizar y consultar todos los posibles caminos del entramado de condicionales con el experto fue mucho. Ahora, cuando veo un código del tipo hadouken code aparece un tic en mi ojo derecho, comienza a saltar sin ningún control, secuela de todas las veces en las que tocó meterle mano al sistema legado cuando había cambios en la normativa gubernamental o reglas de negocio por cobro o exención de tributos.

![Función de registro en PHP con más de diez «if» anidados que forman una punta de flecha; Ryu, de Street Fighter, lanza un hadouken desde ella](./img/codigo-limpio-1.jpg)

Pasé más de una noche en vela tratando de encontrar, mentalmente los corner case y los edge case, no estaba tranquilo, sabía qué escenarios solapados podrían ocurrir y con solo imaginar que el programa hiciera un cálculo donde se cobre más o menos impuesto me quitaba el sueño.

Los compañeros de trabajo de ese entonces me compartían memes (al igual que hoy, estaban muy de moda en esa época) no sé si para darme ánimos de forma cruel o para regocijarse que no eran ellos los que estaban realizando el mantenimiento del sistema legado. Me he tomado la tarea de buscar algunos (de los que recuerdo y en su momento me causaron más gracia) para compartirles, ahora es una forma pírrica de reírse del karma del desarrollador.

![Meme «Fixing bugs on legacy systems»: un hombre saca con cuidado una pieza de una torre de Jenga a punto de caer mientras otros miran](./img/codigo-limpio-2.jpg)

![Meme «Supporting legacy systems»: un joven infla con la boca la llanta de un camión](./img/codigo-limpio-3.jpg)

Amigo, si se le ha pasado por la cabeza la refactorización, también a mí en su momento, y se llegó a proponer, pero como los cálculos de tributos daban los resultados esperados no vieron la necesidad de hacerlo. El objetivo de la refactorización se centraba en la reducción de la complejidad ciclomática y complejidad cognitiva, dejar el código en estado de “abierto para extensión, cerrado para modificación” cumpliendo la O del principio SOLID, adicionar cláusulas de guarda que delimitan los casos excepcionales y mejorar las pruebas unitarias.

La solución para mi karma y mi tranquilidad mental fue solicitar cambio de cliente con la empresa que tercerizaba, afortunadamente en cuestión de dos meses estaba en otra empresa y en otro proyecto.

Me enteré luego, por medio de los amigos, que el soporte de ese código legado se lo habían dado a un desarrollador Junior y quisiera compartir (de forma retroactiva y cínica) mi meme al desafortunado, por favor, permítanme esta última concesión para poder cerrar este capítulo de mi vida.

![Meme: Bane, rotulado «legacy code», recibe con los brazos abiertos a un personaje en traje rosado rotulado «junior»](./img/codigo-limpio-4.jpg)

No me malinterpreten, no todos los sistemas legacy son mud ball. He trabajado en desarrollos que llevan muchos años y le siguen dando valor a la empresa y la mantienen competitiva, sus desarrolladores se han esforzado en que siempre esté en modo green field. Considerando que los sistemas tienden al caos (recuerden a Shannon con su teoría de la información), mantener los sistemas en este modo es un esfuerzo que bien vale la pena hacer.

En mi periplo por el desarrollo de software, me he encontrado código que se ve inofensivo, pero son un quebradero de cabezas y siempre su uso es una suerte de ruleta rusa, donde se sabe que de muchas tiradas en alguna de ellas le va a explotar en la cara. Me explico con un ejemplo.

```java
var principalCustomer = header.getCustomers()[0].getId();
```

Para que la sentencia funcione se deben cumplir varios supuestos, entre ellos algunos propios del lenguaje de programación y otro de tipo funcional. Uno de los supuestos es que la lista de Customers cree el arreglo y no sea nulo, otro sería que siempre haya como mínimo un elemento en el arreglo y que ese primer elemento Customer siempre tenga un valor de id, estas son las condiciones a nivel de programación. Pero hay una más crítica de tipo funcional y de diseño, nuestra memoria es frágil y recordar que siempre en la primera posición de dicho arreglo se encuentra el principalCustomer es el otro problema. En Java siempre ha sido un incordio el manejo de los null, lenguajes como Kotlin lo hacen de una manera más elegante que nos evita caer en problemas de definiciones de objetos y/o retornos nulos.

Java introdujo el concepto de los Optional en su versión 8 para paliar con el problema, pero aún continuamos haciendo validaciones como if (someObject == null), perdiendo la oportunidad de hacer un código moderno y más fácil de escalar. El Optional también proporciona una forma sencilla de lidiar con las excepciones, en lo particular prefiero el uso de Either, a mi parecer el código es más sencillo de leer. Recuerden que nulidad, indefinido, vacío son conceptos para que tener claros cuando desarrollamos..., siguiendo con los memes, les comparto uno para que les ayude a visualizar los conceptos.

![Meme de portarrollos: «Non-zero value» con papel, «0» con el tubo vacío, «null» sin tubo y «undefined» sin portarrollos](./img/codigo-limpio-nulo.webp)

La línea de código utilizada anteriormente también oculta dos problemas de tipo conceptual. El primero es que rompe el principio de tell don’t ask, donde la clase que implemente la clase Header automáticamente la obliga a conocer su implementación, es decir, para obtener el principalCustomer debe saber que está en el primer elemento de un arreglo que ni siquiera es su responsabilidad. Violar el principio de tell don’t ask siempre trae la consecuencia de un fuerte acoplamiento, ummm la verdad en este caso fuerte acoplamiento es un término bastante laxo, se debería hablar de soldadura, amalgama, indivisibilidad con la clase Header.

El otro problema que tenemos en esa inofensiva línea de código es la pérdida del concepto de negocio principalCustomer, diluido en una estructura de datos (el arreglo en este caso), el uso de forma indiscriminada de valores primitivos propicia estos problemas que es un code smell llamado obsesión por los primitivos. Me imagino que vienen a su mente métodos y constructores con infinitos parámetros y el patrón builder con una lista interminable de datos sin ningún contexto de negocio, en lo personal prefiero utilizar los name constructor que me permiten dar semántica al código.

Me despido, antes quiero agradecerles por llegar hasta el final, han conocido algunos karmas que cargo, pero les aseguro que tengo muchos más para compartir. Espero que al leer estas experiencias les ayude a mejorar su karma, podemos adaptar el dicho que dice “Hoy por ti, mañana por mí” como “hoy codifico por ti, mañana codificarás por mí”.
