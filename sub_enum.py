
import sys 
import dns.resolver

domain = sys.argv[1]

with open("subdomains.txt") as f:
    subs = f.read().splitlines()

resolver = dns.resolver.Resolver()

for sub in subs:
    fqdn = f"{sub}.{domain}" 

    try:
        answers = resolver.resolve(fqdn, "A")
        for rdata in answers:
            print(f"[+] {fqdn} -> {rdata.address}")
    except  dns.resolver.NXDOMAIN:
        pass
    except  dns.resolver.NoAnswer:
        print(f"[?] {fqdn} -> exists, no A record")
    except dns.resolver.Timeout:
        pass
