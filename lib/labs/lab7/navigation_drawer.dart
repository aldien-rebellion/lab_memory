import 'package:flutter/material.dart';
import 'package:labs_memory/labs/lab7/InfiniteScrollPage.dart';
import 'package:labs_memory/labs/lab7/PullToRefreshPage.dart';
import 'package:labs_memory/labs/lab7/all_book_page.dart';
import 'package:labs_memory/labs/lab7/lottie_screen.dart';
import 'package:labs_memory/labs/lab7/main.dart';
import 'package:labs_memory/labs/lab7/search1_page.dart';

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[buildHeader(context), buildMenuItems(context)],
        ),
      ),
    );
  }

  Widget buildHeader(BuildContext context) => Container(
    color: Colors.blue.shade700,
    padding: EdgeInsets.only(
      top: 24 + MediaQuery.of(context).padding.top,
      bottom: 24,
    ),
    child: Column(
      children: const [
        CircleAvatar(
          radius: 52,
          backgroundImage: NetworkImage(
            'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUSExIVFRUXFRUXFRAVFRUXFRUVFRUXFxYVFRUYHSggGBolHRUVITEhJSkrLi4uFx8zODMsNygtLisBCgoKDg0OFRAQFysdHR0rLS0tLS0tLS0tLS0tLS0tKy0tLS0tLS0rLS03LS0tNy0rLS0tNy0tLS0tKysrLSsrK//AABEIAQMAwgMBIgACEQEDEQH/xAAcAAACAwEBAQEAAAAAAAAAAAAABQMEBgIBCAf/xABFEAABAgMEBAoIAwcDBQAAAAABAAIDBBEFEiExQVFhcQYXIlSBkZOx0dMTFDJCU3KSoQdSwRUWI2Kio9JDsvAkM4Lh8f/EABkBAAMBAQEAAAAAAAAAAAAAAAACAwEEBf/EACARAQEAAgMAAwEBAQAAAAAAAAABAhEDEiETMVFBIgT/2gAMAwEAAhEDEQA/AP2tCwPGtK6ZebG0tgU+0ZTw/wATpU/6MyNpbBp9oq3rS98f1t0LOM4YQnMvwoUWL/JD9DfH/i6IEnjfijLMcWulZtrhm0sgAjoMZGqO0/W7QsGPxUlebzX0wPOXvGnK83mvpgecjrR2jdoWE405Xm819MDzkD8UpXm819MDzkdaO0btCw3GhK6IE0dzYPmrtn4ly5FfV5obCIFR/eR1o7RtkLE8Zct8CZ+mB5q6b+JMsf8ARmOqD5qOtHafraIWLP4kS3wZjqg+apIf4hy7soMfpEHzEao7T9bBCyLvxAlxj6GYO4QfMUY/EWX+BMdUHzVvWjtP1skLJN4fy5/0o/VC8xWIfDSCcocX+15iOmX4z5Mf1pULPfvbC+FG/tf5rr96ofwov9v/ADTfFn+M+XD9P0JCOFEP4UX+3/muv3mh/Ci/2/8ANHxZ/g+XD9PELPzHCuGxpcYUYgahDr/vVM8PoHwZjqg+YlyxuP3DTPG/VaxCxLvxMlQSPQzOH8sHzUJW7flMPIbgvHS2lpoft1KtLRwQKHQFaZEXQ5aIMxEhm8KinvNP6J5B4QtituzMJsVuh2TxucMUnDlxEl2uxyOsfrrQNncTg/Ci4ysYV+BEIDtwdp6UjnZKJCddiMc07RgdxyK5bEezE/U39Qn0pwncIZEW7FhjNrwChsZ9ja7BrXM1EAoAcDqzPgFDOWiIryWMDIYPJYK9GOldSkEucDToS7MmljoCvQJR5yBOyif2VwcwD4mH8ulPYUNjBRoT44lyyY6DZUR+ICtO4MvIqHAHUclqTFoFD60qTGQu6xkzZkWHg5tdoyKrNLgKEELemK05qGPZ7H5hF45/GzL9YyDOUNCphEBqm1o8FQBfhkkjGiQtN110hTuNxN9/SYkhdQ5shLokwYZxxZXpbXSNilc8aDUaDrWbZcTqBapGlMYFrg5rJ316IpTzKxO4RuoU205FWmOWChTZGlXZe2nN0qmPL+p5cX4106Kw3DZ3YrMOcrsK3WkUdpCW31Hnsy9ivDNeUomDynfMe9C5mHcp3zHvXi53SzbH5XTQq5BtAjB46QlZFF02NoOIVNl00cKMCKg1U7YizkJ5GLD0JjLTtcHYFNKS4mwekc3NelJHstH3OtWbSmLrbo9p3cl0Fl54aMhmVlp8cV6Rl3PIOTRgG69C/QODNkthtEVwBPujUkVgSV94Ghb2JDuw6BbjGZX+F1oWmBmlUS3aZBVbddyklUOTms+nTxcEs3TiLbTiuIc+daVhqkAUfnq84MT6DNg6cVYgTRbpSCAFaCrj/wBFLlwYtXJzwOlc2nwfhx6vbg/7ErNsikJzZlrEEArow55l5XJycFx9xY61ZUsJa8UORCUykYscYRypVp1DUv1HhNZ7Y8L0jQL4HXsX5c8UiUPunDbsRYnLtOIwK6ERVJ+612LAK6WktP2wUQcPdiEbHiv9TfBG2aMDEQHpfWIMbt4fmYb32z+yGTQ19Bz6lgNGxaJtDdVoOxZwRl423nNddIBaMKZLMq3Gerkd3KdvPevUojWu0uJocz3oU1UE/BoQdYVO6ns9BvQwRqBHUkhKfRI8CuSLrzwCKqoFdlmBsNz8a0IB3rWo48S84v1ZK/Y0tjvSuE4EXRnpWs4My4qCdiwzYWJZt2hpoCbzruSo5UlrRqUc8/Ap/qJ63kydpuqSl1FenjUlVLq4OW7r0+OeBoUjAowpmBR0qmhNVqExcQIatw2qmMJlR6DBVIgLSmLSoJptQqpUzsW08LpWF4aygEUubpxwTe+WnBLLYi3hirY8m/HNyceruEpimJCx9odwSwvKsycYCrDorjsUE2yhqMQciqJARyMipf2hewe1r/mGPXmqD3riqGGtYZyc5mz22/fH7pfHdjnXaMKqP0i9fk3b4rKELsyhDhihKdqrFiX4N05t5J3aEnm4V15CtcHpikW6cnt/qCs29LUId0FUThQxtVdnKtgtacDUkriWYAC45DLeuJiKXAV0uFBsSmjmTh0PQt7wYg5LESHLiU0BfonB2FRYo0zMqKhaz6NzVt7qCpWctWdvYBbll4TGf6LY76lcBRRG0PKwqKiuFQciNi9Y/auKy16GOWkoYrMOEvIDaqZrcSl1o8u3TTQ0U8FyqwGkuxVtjKJoXIPJUb34KyFHEhYVCfZCmOcUptEpxMtSa0MkY+UuU8ZpgrENcjWqkgEf9t5w90qG9Ry6aQ+rT0b10z6clnqrMw7pIUIcmbmekbdODm5HXsKUvFDTUtLp04qzGPsjU0eKpVVyZPLOyg6gFlaidmUKN78TvQsMtykW64HS0gjoW1moLYjNhANfusTGZdctFKTRMBkPSTdr/L/8T/SU9UYkS9yW+yMANe1cRuS4A6ASdmHimdoS4hVeBqujVgpLFkGxTWLUil5zG4EgmjRXRrSW6Vxx34UWK8tNQKk1w2nJfo/BGJQgxgbtDUDB1TljsVZvBuC0GKwFuHJYTgE2kJQBtSj7PcdeVftybgtYy65/KJaGlrauJwDakEHHSs1aEAtN0hpOn2nUOqpOO+gTmWDCAHnlsimJDFM+TT7EArPTMw4OxaTrKlafHFG6UDsSwE0pjXIaFTjSIxAvM/qb1HEdBTWWtBmmrTqIU74gcMgk9ULYEtEhwvSucHUcAABVpB0k1q07CNOaaSEdpaS4UdldOY3qNsNwwpyTmDkRqKZWSYDnO9KHvcH3HOvUNAwFh1EgYdASWKY5IIMRukY613MENpUplMysqKm/EYBjymh3VRJ7TsehvxYtIQpdA9t1RUChwBRL6LY7LgcQaqWFiEjiTkFuDIJND7Toj8egFWIlqiIamFjhiIjxlsyVOqPyRNNwcCsxaWR3LYxJqFEa1oHo3U5RINCdFTX70SHhBYUZrHPDb7McW403gY0xzyW6Z3YMuzKhhOpE6FLM1DRrJUTfaG5V/iP9XH+3UbFRtNlIjqb+sJgNaXWg6rydy3EZfSCEKuA1kd6sx3Ve75j9sFDKe235gpIeJd8zu9NSK78yhdvbid6Epji1oNKHYE1sqAWGGHZ0JpvC4n4Ic0dHcrkActtfyqmSeM26tht+43QXY7gCVJwRjXYkR5y5HRR2Hco7S9pg29+CvWDL1N3IOi/0sFT/ALlz8ldfB5ZWxnTQNOh4rTVVTtHJpsVe14oIBGhzQNykhOrRZhdQ/Nju7Li+kRu/vVhkjU5KG04ZBqE5lZkRGhwzoA4ajRLb6M/847hVMWK05tG8KSUkGtP/ACicxHck7lXA5NU8siHuSB0tWgAqToCQTkWGYl1jS0Nc4vx9t5AaXbKBoHQm89aXo21aaP8AdOo61mw0lxccySSdZJxUuXL8dH/Px3+rU0S1zKE3S5tQccKiqu2/EvRi33Wk0FSczWuOleTcqDCaToNejUibhh7g9oIa4DM1NRgalLhibkcS8sx3uhXGWZDHuhSykiRjXoVowTrXfx8eOvXn8nJq+RSiSLKZK1ZlWw6Y1aSAdmqvSuXMcllq2+yWaYZaXPc15YRSgcRTlbMip3UrMbclThybOMvEJc31geyWsa11/UbppTXUL8yhZV2nqS+0i6/jXpTKDDo0A5o2rHMd5oaBLS6uK0sswAKrOWa12I5J16DvCaQmWRVZ7eWNlT1BdS2neV5R0JxqNBAOg1GgruTGCywRE8YnehdvGJ3oWGa6FjQbkB/8SvR0BeyRFW9ChgsJcHVzOeyqpkXCLM/FxYdo6lprCkS4CmVx5vanGIcOpoWQnnVc4aroH6laXgfbfIfCcaBjHPDjsoA3pc4LnvrpwN5qGWQqOpW8MlzLTZFFSj2iIlGA3iBecRkMaY6sSvGFTt0t9tHMND2gqvLQnMNWneNB3riUj1arLXqdvq2MmtVadNVFCOkKKLM0bQDFQOiqo6YrW6K0zojsT4pvxXmGZudiqss0E9KliNe40IoNSswJWmhJatjNLU4B6O7rC5sehYGnQcFNPS5uA7FTk3YKm9IZTZ3FBbjoVeNOALn1kkUOK4MCuKtOXxz3h/R64MzlRYThdyyIg0OPUVq7RGFEgnIgGYrXDxS9/ROKRi7Zk71x4OGneu4VCVbhERGEDAY06FWY2gKph6nlNJg9e31XvoLl0uavJlodQUwJVNrACQMqq1DfiT+VpKqSuIqp0+KF4xO8oUjxid5QlO0tnnEV1LuTiXQ6uglo61WgPoQRsU0y3DDS6qbkZx/iJ/tOcdA71Q9YLMRk4U681JaEU1cAc6BQRYBENzjsoFFdo+CceoitbWhDC4mlXEE3RuGPWngWc4G+zEPydxWjCTKK4VNCeQmcJ1BUpdKNq4LqJNgknNowG/Wo6Xl0vxnYKjLzdwHChr1rltoA11BRR5gE0pXCqNN7xNLcIQYno3sLDoccWnpT6FON1BZGGA40oK6KLRi4WA8q+G0IFLriMAanLasuNE5FmLHDjRUZiWDKFp6EqfDiucP4lNbcq9KYyzHj2yO9bJf6Xcq1CKt3qBLJiIW8oZDMbNakMyC3NFum62qWpFCzk84Xa/N1XT4JjaEapolVot/hOOpru4hNj6ln4y1hxTdPciM+hI2qKxn0N06VJNijnDaujD7c+fqIRF6YqpPiUXBjK+3LftciRbsKI7XRvWuZM8kKxZjGvpe9ltXOJoQOg4E6lWfGxJGklJTwPOJ3oVd8XE714sNprJWEHMzoaYL2NW7qIHWqcKJQKeE7kPJ1UCbP6ZxljI9HEuFdNSvI04Tnjs0KUtrDx/MqUwQaNGlRWaDgTGLhH+ZvcVqgsrwJZdMYfL+q1ISZrYLdmnlEfyup1JeJa8OUSABRWpd114O37Jg2ECKaMVNWzZdKRYVboI3JmyWYdAWS4S2WWs9JDqHszpWpauLKtCaLBdcHYYBwPeFWYl1ptGyrBkAp/RBYuz+GLg8smIRaa0vMxHUTVO4PCKC7ERKb2kI6m0tzdnk5HFUYsSJDwdUjWpm27DOTwVVmp68dexFidmqll7SBNCo3vuktHsnlN/UdCVR4T82NO5XC83ReFCAfupXE8ypZak3caXnYBvKoT/CBr5d7GhtcMQKEF2BBOkHOmxWIc3WchwSR6MteYoLQ5rm3SS0tdho6Ek4Rwy+MGNY1kMNYWsYwsFbovONcXOJriejAqmMRtVrOg1derkMNpXsxVxNNakZRtAM6KCafQG7ozoqYxOlkZ1CQoHPXL34rkqyOvTuVi0aBorU7VSiNLXY9etdtihpu7lccwPbTqSgqc7EoQ+EanDSvFmjP0S0bBaKGE7R7Dt2gpfK1YCHNIx0hMYs0aDcEqtWLeGNcNR702d2XDGxNHiNiNoAs3GjejOW5MpaI66S05H7U0qta8AOYHjUCd+lRWNuB0wDEcNJbXqP/ALWsK/P+BMT/AKoDWx4+1f0X6A8YpclsErE0lPZCVQXJnJlSqsE1CqEthSBYbzKbtFE8iMULSBgVuOR5Jb6T2zYjY4BDbkQe9TA7DrVazeCEQYxS27opXFbGERTWu33SMVWK3DFkZ2xwKXG0AzIUtmSQHLd0BPpqKwNIHUlcHE7Flc+eOhHYKHQktoTINTkAr1rTNOSOlZu14n8Nw14daVG0pseaPpokfHG8Af5SKBcWtPmrRUk3RiccNFOpW7Nay7Fh1F4QnFhOVfFJWyw9o6P+UVIm7cbranMqpAmTlo0ribmS40yCjhEAUGaaFr20GspUZ6lRCsvl6qs7NORPOnl7gO5XJOYVBrbxVg0bmehZsdVt7sTvQqhjBCNjTanIDYFTnIeCamDkdgVWahVwUd7dHXTPwI/o3EH2XZlWjCzafZIzViYs68KJZGc+FyXYty3LSVxwbBZOQtQcQabQR4L9PjQsKhfm1nODY7HA1xX6bLxbzQRTLFvgiw+KkH0OKZSUwKhV48qHZYHUVQMcwXtvjCue9J1U21wUceWDhTLaFBLTrSBiOtWDMN1hJqxTHKF0RsWHkbw1aVD+0IxNLiaujAhc3gMU3at7FghvOLqBdxXBrSpZqaASGdnb2AOCNpZZIJh5JqVm7YnP4jWDRnvTyPEoFkPTXojiR7xpRNIlU0rBIFfeOkq2yABgcV3BbkXFXC4DIJrWSFkWx2uNcR0rltjwhpcUz9E55zoEyk7PGpZ2b02z/wCwg78wCZyPBSFT2Os1WmlZQakwbCT94zoyv7sQR7gG5U5ngpBdocDrBP6ramCufVUtzNMH5lF4MAEgPdgSNGtC2kxK8p3zHvQjsXqpgYDcO5FFYZCwG4L30aTSqsWKlOSTXZhNSxRRoKeFz9ZSPZLmEOh4093StzYsQGG05ggZjI6QdSVGEpJGbMI5Vac2/qFtoxaNwrpG52PU7MJZbcG9D04ZY3h15hMpch4vMOB0aOpV5plM29IqEuz2bjJys65hoSUybPFwJvLmekQ+tDQ7Rj1pI6Vc3B2tNJKhqw8g2g8kAO8Fdda5ugF2SyzQ4ZA9RXLxEPunqW3GDtYczdqF2AK6lIWFXHPQoLLsx2Dn4bCKpvElyRRo+1ElhsZb6TT0WuAVOVsdxNRhXStLL2MNOKbSsgBoWbU6M3LWABi4VV+NIMaMgncZoASqbdVY3WlCGwVTSVhKpBhGqbS0NJTrUFimbDRDYpmNWM2jbDXYhqYNXoamhKz8xD5bvmPevVLMN5bvmPehOnp+Mesv+I/63eKPWX/Ef9bvFRIVUUvrL/zv+p3ij1l/53/U7xUSEBL6w/8AO/6neK89M78zvqKjQgJWTLxlEeNz3DuK9M3E+LE+t/ioUICX1h/53/U7xQZh/wCd31O8VEhASiYeMnu+p3ij1h/53/U7xUSEBL6y/wCI/wCt3ivfW4nxIn1u8VChATici/Fido/xXvrsX4sXtH+KroQNpzORPixO0f4rz1mJ8R/1u8VChATetRPiP+t3ivRORfixO0f4qBCAsevRfjRe0f4r31+N8aL2j/FVkICz6/G+NF7R/ij9oRvjRe1f4qshAT+uRfixO0f4r1V0IAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCAEIQgBCEIAQhCA2fFXa/Mj28r5qOKu1+ZHt5XzV9OIQHzHxV2vzI9vK+ajirtfmR7eV81fTiEB8x8Vdr8yPbyvmo4q7X5ke3lfNX04hAfMfFXa/Mj28r5qOKu1+ZHt5XzV9OIQHzHxV2vzI9vK+ajirtfmR7eV81fTiEB8x8Vdr8yPbyvmo4q7X5ke3lfNX04hAfMfFXa/Mj28r5qOKu1+ZHt5XzV9OIQHzHxV2vzI9vK+ajirtfmR7eV81fTiEB8x8Vdr8yPbyvmo4q7X5ke3lfNX04hAfMfFXa/Mj28r5qOKu1+ZHt5XzV9OIQHzHxV2vzI9vK+ajirtfmR7eV81fTiEB8x8Vdr8yPbyvmo4q7X5ke3lfNX04hAfMfFXa/Mj28r5qF9OIQAhCEAIQhACEIQAhCEAIQhACEIQAhCEAIQhACEIQAhCEAIQhACEIQAhCEB//Z',
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Pongsakorn Kutpromma',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        Text('AKA Aha', style: TextStyle(fontSize: 28, color: Colors.white)),
        Text(
          'pongsakorn.kut@ku.th',
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ],
    ),
  );

  Widget buildMenuItems(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    child: Wrap(
      runSpacing: 16, // vertical spacing
      children: [
        ListTile(
          leading: const Icon(Icons.home_outlined, color: Colors.blue),
          title: const Text('Home'),
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const MyHomePage(title: 'Home Page'),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(
            Icons.search_off_outlined,
            color: Color.fromARGB(255, 33, 243, 128),
          ),
          title: const Text('Search'),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const Search1Page()),
            );
          },
        ),
        ListTile(
          leading: const Icon(
            Icons.play_circle,
            color: Color.fromARGB(255, 33, 243, 68),
          ),
          title: const Text('Lottie Animation'),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const LottieScreen()),
            );
          },
        ),
        ListTile(
          leading: const Icon(
            Icons.favorite_border,
            color: Color.fromARGB(255, 241, 60, 60),
          ),
          title: const Text('Favourites'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.pets, color: Colors.orange),
          title: const Text('Pets'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.search, color: Colors.pink),
          title: const Text('Search2'),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const AllBookPage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.refresh, color: Colors.orangeAccent),
          title: const Text('pull to refesh'),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const Pulltorefreshpage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.medical_information_outlined, color: Colors.purpleAccent),
          title: const Text('infinite scroll list'),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const Infinitescrollpage(),
              ),
            );
          },
        ),

      ],
    ),
  );
}
