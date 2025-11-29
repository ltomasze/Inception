# Inception

This project must be completed on a Virtual Machine. It sets up a web infrastructure consisting of Nginx, WordPress, and a MariaDB database using Docker Compose. The entire process is automated with a `Makefile`.

## Getting Started

To run the project, follow the steps below.

<table>
  <tr>
    <th>Step</th>
    <th>Description</th>
    <th>Command</th>
  </tr>
  <tr>
    <td>1</td>
    <td>Rename the <code>.envExample</code> file to <code>.env</code>. This file contains all the necessary environment variables.</td>
    <td><pre><code>mv srcs/.envExample srcs/.env</code></pre></td>
  </tr>
  <tr>
    <td>2</td>
    <td>Open the <code>srcs/.env</code> file in an editor and replace the default passwords with your own secure values.</td>
    <td><pre><code>nano srcs/.env</code></pre></td>
  </tr>
  <tr>
    <td>3</td>
    <td>Run the project. This will automatically generate SSL certificates (if they don't exist), build the Docker images, and start the containers.</td>
    <td><pre><code>make</code></pre></td>
  </tr>
</table>

## Accessing the Website

After the containers have started successfully, follow these steps to view the site in your browser.

#### 1. Configure your `hosts` file
You need to tell your system to resolve the `ltomasze.42.fr` domain to your local machine.

Open the `/etc/hosts` file with administrator privileges:
```bash
sudo nano /etc/hosts
```
Add the following line to the end of the file:
```
127.0.0.1 ltomasze.42.fr
```

#### 2. Open the site in your browser
Navigate to:
**https://ltomasze.42.fr**

> **Note:** Since the SSL certificate is self-signed, your browser will display a security warning. You must accept the risk to proceed.

#### 3. Access the WordPress Admin Dashboard
To manage your site, log in to the admin panel at:
**https://ltomasze.42.fr/wp-admin**

Use the credentials defined in your `.env` file (`WP_ADMIN_USER` and `WP_ADMIN_PASSWORD`).

## Useful `make` commands

*   `make` or `make all` - Builds and starts the entire infrastructure.
*   `make down` - Stops the containers.
*   `make clean` - Stops and removes containers, volumes, Docker images, and SSL certificates.

---

# Inception (PL)

Ten projekt musi być zrealizowany na maszynie wirtualnej. Uruchamia on infrastrukturę webową składającą się z serwerów Nginx, WordPress oraz bazy danych MariaDB, korzystając z Docker Compose. Całość jest zautomatyzowana za pomocą `Makefile`.

## Uruchomienie

Aby uruchomić projekt, postępuj zgodnie z poniższymi krokami.

<table>
  <tr>
    <th>Krok</th>
    <th>Opis</th>
    <th>Polecenie</th>
  </tr>
  <tr>
    <td>1</td>
    <td>Zmień nazwę pliku <code>.envExample</code> na <code>.env</code>. Plik ten zawiera wszystkie niezbędne zmienne środowiskowe.</td>
    <td><pre><code>mv srcs/.envExample srcs/.env</code></pre></td>
  </tr>
  <tr>
    <td>2</td>
    <td>Otwórz plik <code>srcs/.env</code> w edytorze i zastąp domyślne hasła swoimi własnymi, bezpiecznymi wartościami.</td>
    <td><pre><code>nano srcs/.env</code></pre></td>
  </tr>
  <tr>
    <td>3</td>
    <td>Uruchom projekt. Spowoduje to automatyczne wygenerowanie certyfikatów SSL (jeśli ich brakuje), zbudowanie obrazów Docker i uruchomienie kontenerów.</td>
    <td><pre><code>make</code></pre></td>
  </tr>
</table>

## Dostęp do strony

Po pomyślnym uruchomieniu kontenerów, wykonaj poniższe kroki, aby wyświetlić stronę w przeglądarce.

#### 1. Skonfiguruj plik `hosts`
Musisz poinformować swój system, aby kierował domenę `ltomasze.42.fr` na Twój lokalny komputer.

Otwórz plik `/etc/hosts` z uprawnieniami administratora:
```bash
sudo nano /etc/hosts
```
Dodaj na końcu pliku następującą linię:
```
127.0.0.1 ltomasze.42.fr
```

#### 2. Otwórz stronę w przeglądarce
Wejdź na adres:
**https://ltomasze.42.fr**

> **Uwaga:** Ponieważ certyfikat SSL jest generowany lokalnie (self-signed), przeglądarka wyświetli ostrzeżenie o bezpieczeństwie. Należy je zaakceptować, aby kontynuować.

#### 3. Dostęp do panelu administratora WordPress
Aby zarządzać stroną, zaloguj się do panelu administracyjnego pod adresem:
**https://ltomasze.42.fr/wp-admin**

Użyj danych logowania zdefiniowanych w pliku `.env` (`WP_ADMIN_USER` i `WP_ADMIN_PASSWORD`).

## Przydatne polecenia `make`

*   `make` lub `make all` - Buduje i uruchamia całą infrastrukturę.
*   `make down` - Zatrzymuje kontenery.
*   `make clean` - Zatrzymuje i usuwa kontenery, wolumeny, obrazy Docker oraz certyfikaty SSL.
