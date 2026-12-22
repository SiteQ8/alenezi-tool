<!-- logo -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="about/logo-dark.svg">
    <img src="about/logo.svg" height="84" alt="AlEnezi Tool">
  </picture>
</p>
<!-- /logo -->

# AlEnezi Tool

One Bash menu for capture the flag competitions. It asks for a file, a text or a target, writes the command, runs it and keeps a log of what you ran. Its other name is SITE.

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

It keeps three files in your home folder: `.alenezi_notes.txt`, `.alenezi_flags.txt` and `.alenezi_session.log`. The last one holds every command the menus ran, with whatever you typed in it.

## Limits

- When a program is missing or ends with an error the menu says so and goes on. It does not install anything for you.
- `c` looks for a program by its usual name, so one that is installed under another name is counted as missing.
- What you type goes into the command as it is. Do not paste text from a source you do not trust.

<!-- about -->
## The author and the book

<a href="https://cyberingulf.3li.info/"><img src="about/books-en.webp" width="360" align="right" alt="The two books standing side by side, the English textbook in front and the Arabic reference behind it"></a>

AlEnezi Tool is by [Ali AlEnezi](https://3li.info), a senior security architect in Kuwait who leads security architecture at one of the largest financial institutions in the country and chairs cybersecurity risk committees in the financial sector in Kuwait and the Arabian Gulf.

Its information is used to update his textbook, [Cybersecurity in the Gulf](https://cyberingulf.3li.info/). The sections of the menu are the kinds of challenge that competitions bring. Each one that is added has its match in the book, in what a competitor should learn to prepare for it. It adds:

- Worked examples of encodings and old ciphers, from Base64 to Vigenere (chapter 7, Cryptography and Trust Infrastructure)
- Examining an unknown file step by step: its type, its text, then what is hidden in it (chapter 19, Security Operations, Threat Intelligence and Incident Response)
- The kinds of challenge in a capture the flag competition and the tools of each (chapter 21, People, Culture and Workforce)

<br clear="both">

<div dir="rtl">

## عن الأداة والكتاب

<a href="https://gulfcyber.3li.info/"><img src="about/books-ar.webp" width="360" align="left" alt="الكتابان واقفان جنبا إلى جنب، المرجع العربي في الأمام والكتاب الإنجليزي خلفه"></a>

&rlm;AlEnezi Tool قائمة واحدة بلغة Bash لمسابقات التقاط العلم، تسألك عن الملف أو النص أو الهدف ثم تكتب الأمر وتشغله وتحفظه في سجل.

الأداة من إعداد [علي العنزي](https://3li.info)، وهو مهندس وقيادي في أمن المعلومات يقود هندسة الأمن في إحدى كبرى المؤسسات المالية في الكويت، ويرأس لجانا لمخاطر الأمن السيبراني في القطاع المالي في الكويت والخليج العربي.

تستخدم معلومات الأداة في تحديث كتابه [«المرجع الخليجي الشامل في الأمن السيبراني»](https://gulfcyber.3li.info/).

أقسام القائمة هي أنواع التحديات في المسابقات، فكل قسم يضاف إليها يقابله في الكتاب ما ينبغي أن يتعلمه المتسابق ليستعد له.

- أمثلة على الترميز والتشفير القديم، من Base64 إلى شفرة فيجنير (الفصل 5، التشفير)
- فحص ملف مجهول خطوة بعد خطوة، من نوعه إلى نصوصه إلى ما أخفي داخله (الفصل 15، الاستجابة للحوادث والتحقيق الرقمي)
- فئات التحديات في مسابقات التقاط العلم وأدوات كل فئة (الفصل 19، المسيرة المهنية في أمن المعلومات)

<br clear="both">

</div>
<!-- /about -->

## License

MIT, see [LICENSE](LICENSE).
