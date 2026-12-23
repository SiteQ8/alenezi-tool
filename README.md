# <img src="about/mark.svg" width="36" height="36" alt="" align="center"> AlEnezi Tool

<!-- film -->
![Ten seconds of AlEnezi Tool: a clue goes into 3 and 19, one of twenty-five lines makes sense, and the flag is saved with 0 and 3](about/flow.gif)

One menu for the tools of a capture the flag.

**[How it works](https://github.3li.info/alenezi-tool/)** | [بالعربية](#بالعربية)
<!-- /film -->

It is one Bash script. It asks for a file, a text or a target, writes the command, runs it, and keeps a log of the programs it ran. Its other name is SITE.

It is for competitions, for learning, and for systems you own or have written permission to test. Testing a system without permission is a crime in Kuwait and across the Gulf, whatever the intention.

## Run it

```bash
git clone https://github.com/SiteQ8/alenezi-tool.git
cd alenezi-tool
bash alenezi.sh
```

It needs Bash 4 or later, and Python 3 for many of the text conversions. The menus call other programs, so install the ones you use. On Kali most of them are there already. On Debian and Ubuntu:

```bash
sudo apt install nmap masscan gobuster dirb nikto sqlmap ffuf \
  hydra john hashcat binwalk steghide libimage-exiftool-perl foremost \
  gdb ltrace strace binutils xxd openssl socat netcat-openbsd tshark
```

The RSA helper needs two Python packages: `pip3 install sympy gmpy2`.

A small test walks through the menu and compares its answers, without scanning anything: `bash tests/menu.sh`.

## The menus

| Key | Menu | What it runs |
|---|---|---|
| 1 | Recon and enumeration | Eight `nmap` scans and a `masscan` sweep |
| 2 | Web exploitation | `gobuster`, `dirb`, `ffuf`, `nikto` and `sqlmap`, and `curl` requests for headers, methods, file inclusion, SSRF and redirects |
| 3 | Crypto and encoding | Base64, hex, binary, decimal, URL, HTML and Morse, then Caesar, Vigenere, Atbash, XOR, JWT, hashes, small RSA and AES |
| 4 | Steganography | `strings`, `xxd`, `binwalk`, `steghide`, `zsteg`, `exiftool`, `foremost` |
| 5 | Forensics and memory | Deleted files, disk images, archives, packet captures with `tshark`, and Volatility |
| 6 | Binary exploitation | `checksec`, `readelf`, `objdump`, `ltrace`, `strace`, `gdb`, and templates to study |
| 7 | Password cracking | `hashcat`, `john`, and `hydra` for SSH, web forms, FTP and Telnet |
| 8 | Reverse engineering | `radare2`, `objdump`, `strace`, `ltrace`, `jadx`, `nm`, and Python bytecode |
| 9 | Network tools | `netcat`, `socat`, DNS, WHOIS and `traceroute` |
| 0 | Notes and flags | Writes a note, saves a flag, and shows the log of the session |
| r | Quick reference | Privilege escalation lists for Linux and Windows, ports, SQL injection and XSS lines, file transfer |

`t` sets a target that the recon menu offers you again, `c` checks which programs are installed, and `q` quits.

It keeps three files in your home folder: `.alenezi_notes.txt`, `.alenezi_flags.txt` and `.alenezi_session.log`. The last one holds every program the menus ran, with whatever you typed in the command.

## Limits

- When a program is missing or ends with an error the menu says so and goes on. It does not install anything for you.
- The log holds the programs the menus ran. What a menu works out by itself, such as the text conversions of menu 3, is not in it.
- `c` looks for a program by its usual name, so one that is installed under another name is counted as missing.
- What you type goes into the command as it is. Do not paste text from a source you do not trust.

<!-- about -->
## In my textbook

<a href="https://cyberingulf.3li.info/"><img src="about/books-en.webp" width="280" align="right" alt="The two books standing side by side, the English textbook in front and the Arabic reference behind it"></a>

Chapter 7 of my textbook, [Cybersecurity in the Gulf](https://cyberingulf.3li.info/), explains the encodings and old ciphers of menu 3. Chapter 19 examines an unknown file in the order of menus 4 and 5, and chapter 21 goes through the kinds of challenge a contest brings.

AlEnezi Tool is the work of [Ali AlEnezi](https://3li.info), a senior security architect in Kuwait. [My other tools](https://github.3li.info/)

<br clear="both">

<div dir="rtl">

## بالعربية

<!-- film-ar -->
قائمة واحدة لأدوات مسابقات التقاط العلم.

**[شرحها](https://github.3li.info/alenezi-tool/ar/)**
<!-- /film-ar -->

<a href="https://gulfcyber.3li.info/"><img src="about/books-ar.webp" width="280" align="left" alt="الكتابان واقفان جنبا إلى جنب، المرجع العربي في الأمام والكتاب الإنجليزي خلفه"></a>

يشرح الفصل الخامس من كتابي [«المرجع الخليجي الشامل في الأمن السيبراني»](https://gulfcyber.3li.info/) الترميز والشفرات القديمة التي في القائمة 3، ويفحص الفصل الخامس عشر ملفا مجهولا بترتيب القائمتين 4 و5، ويمر الفصل التاسع عشر على أنواع التحديات في المسابقات وأدوات كل نوع.

&rlm;AlEnezi Tool من عمل [علي العنزي](https://3li.info)، وهو مهندس وقيادي في أمن المعلومات في الكويت، و[هذه بقية أدواتي](https://github.3li.info/ar/).

<br clear="both">

</div>
<!-- /about -->

## License

MIT, see [LICENSE](LICENSE).
