# Common Network Security Threats: Analysis, Real-World Impact and Mitigation Strategies

**Internship:** AICTE Oasis Infobyte Internship Program  
**Track:** Security Analyst  
**Task:** Task 4 – Research Report: Common Network Security Threats  
**Prepared by:** Kamalesh K

---

## 1. Introduction

Network security is essential for protecting the confidentiality, integrity and availability of information exchanged across computer networks. Organisations depend on network infrastructure for communication, financial transactions, cloud services and business operations. However, cybercriminals exploit weaknesses in network protocols, devices and configurations to disrupt services, intercept communications and redirect users to malicious destinations. Common threats include Denial-of-Service attacks, Man-in-the-Middle attacks, IP spoofing and DNS poisoning. Understanding how these threats operate and applying suitable security controls helps network administrators reduce risks and maintain reliable network services.

## 2. Denial-of-Service (DoS) and Distributed Denial-of-Service (DDoS) Attacks

### 2.1 Explanation

A Denial-of-Service (DoS) attack attempts to make a computer system, network or online service unavailable to legitimate users by overwhelming its resources.

A Distributed Denial-of-Service (DDoS) attack performs the same objective using multiple compromised devices, often controlled through a botnet.

Common forms include:

- **Volumetric attacks:** Consume available network bandwidth with excessive traffic.
- **Protocol attacks:** Exhaust resources in network infrastructure or connection-handling mechanisms.
- **Application-layer attacks:** Overload web applications with large numbers of seemingly legitimate requests.

### 2.2 Real-World Example: Mirai Botnet Attack on Dyn (2016)

In October 2016, the Mirai botnet was used to launch DDoS attacks against Dyn, a major DNS provider. The botnet compromised poorly secured Internet of Things (IoT) devices, including internet-connected cameras and recorders.

The attack disrupted access to several popular online services because their DNS infrastructure depended on Dyn. This incident demonstrated how insecure IoT devices can become part of a large-scale attack network.

### 2.3 Impact

- Websites and online services become unavailable.
- Organisations experience financial losses and reduced productivity.
- Customers lose access to essential services.
- Incident response and recovery costs increase.
- Service interruptions can damage organisational reputation.

### 2.4 Mitigation Strategies

1. **DDoS protection services:** Use specialised DDoS mitigation providers or cloud-based traffic scrubbing services to identify and filter malicious traffic.
2. **Rate limiting and traffic monitoring:** Monitor unusual traffic patterns and apply rate limits to protect network and application resources.
3. **Network redundancy and incident response planning:** Use redundant infrastructure, work with internet service providers and maintain a tested business continuity plan.

---

## 3. Man-in-the-Middle (MITM) Attacks

### 3.1 Explanation

A Man-in-the-Middle attack occurs when an attacker secretly positions themselves between two communicating parties. The attacker may intercept, monitor or modify information exchanged between the parties without their knowledge.

Common techniques include:

- **Wi-Fi eavesdropping:** Intercepting communications over insecure wireless networks.
- **Evil twin attacks:** Creating a fake wireless access point that imitates a legitimate network.
- **Session hijacking:** Taking control of an authenticated communication session.
- **HTTPS interception:** Exploiting compromised certificates or insecure configurations to interfere with encrypted communications.

### 3.2 Real-World Example: DigiNotar Certificate Incident (2011)

In 2011, DigiNotar, a certificate authority, was compromised and fraudulent digital certificates were issued, including a certificate for Google domains.

Google reported attempted SSL Man-in-the-Middle attacks against users, primarily in Iran. The fraudulent certificate could make intercepted communications appear trustworthy to affected users. Browser vendors responded by distrusting DigiNotar certificates.

This incident demonstrated the importance of certificate authority security and proper certificate validation.

### 3.3 Impact

- Theft of usernames, passwords and sensitive information.
- Exposure of confidential communications.
- Manipulation of transmitted information.
- Account compromise and financial fraud.
- Loss of user trust in online services.

### 3.4 Mitigation Strategies

1. **Use HTTPS and TLS:** Ensure websites and applications use properly configured HTTPS with valid certificates.
2. **Use trusted VPN connections:** Encrypt network traffic when accessing services through untrusted networks, especially public Wi-Fi.
3. **Certificate and network validation:** Keep browsers and operating systems updated, validate certificate warnings and use secure wireless configurations.

---

## 4. IP Spoofing

### 4.1 Explanation

IP spoofing is a technique in which an attacker modifies the source IP address in network packets to make them appear as though they originated from another device or network.

The receiving system may incorrectly trust the apparent source address if additional authentication and filtering controls are absent.

IP spoofing is commonly associated with:

- DDoS reflection and amplification attacks.
- Attempts to hide the actual source of malicious traffic.
- Circumvention of poorly configured IP-based access controls.

### 4.2 Real-World Example: GitHub DDoS Incident (2018)

On 28 February 2018, GitHub experienced a major DDoS attack involving exposed Memcached servers.

Attackers exploited IP address spoofing to make the servers send large responses toward GitHub rather than back to the original request source. This reflection and amplification technique generated extremely high volumes of traffic.

GitHub reported that the attack peaked at approximately 1.35 Tbps. Traffic was rerouted through a DDoS mitigation provider to restore service.

This incident demonstrated how IP spoofing can support large-scale reflection and amplification attacks.

### 4.3 Impact

- Attack traffic can appear to originate from innocent systems.
- Network administrators may struggle to identify the actual source.
- Spoofed packets can be used in reflection and amplification attacks.
- Poorly configured IP-based trust mechanisms may be bypassed.
- Network availability can be affected.

### 4.4 Mitigation Strategies

1. **Ingress and egress filtering:** Apply source address validation at network boundaries to reject packets with invalid or unexpected source addresses.
2. **Avoid IP address-only authentication:** Use strong authentication, access controls and cryptographic verification instead of trusting source IP addresses alone.
3. **Firewall rules and monitoring:** Configure firewalls to filter suspicious traffic and monitor unusual source address patterns.

---

## 5. DNS Poisoning / DNS Spoofing

### 5.1 Explanation

The Domain Name System (DNS) translates human-readable domain names into IP addresses so that users can access websites and other network services.

DNS poisoning, also called DNS cache poisoning, occurs when false DNS records are inserted into a DNS resolver's cache. DNS spoofing can also involve sending forged DNS responses to mislead a client or resolver.

As a result, a user requesting a legitimate website may be directed to an attacker-controlled destination.

### 5.2 Real-World Example: The Kaminsky DNS Vulnerability (2008)

In 2008, security researcher Dan Kaminsky disclosed a serious DNS cache-poisoning weakness affecting multiple DNS implementations.

The vulnerability involved weaknesses in the DNS response-matching process, including predictable transaction identifiers. Attackers could attempt to inject forged DNS information into caching resolvers.

The issue affected widely used DNS software and led to coordinated security updates. DNSSEC validation was identified as the definitive protection against this class of cache-poisoning attack.

### 5.3 Impact

- Users may be redirected to fraudulent websites.
- Login credentials and sensitive information may be exposed.
- Users may unknowingly interact with malicious services.
- Organisations may experience service disruption.
- Trust in DNS infrastructure can be damaged.

### 5.4 Mitigation Strategies

1. **Deploy DNSSEC validation:** Use DNS Security Extensions to authenticate DNS data and verify its integrity.
2. **Patch DNS software:** Keep DNS servers and resolver software updated with security fixes.
3. **Secure DNS infrastructure:** Restrict unauthorised DNS changes, monitor DNS records and use trusted DNS resolvers.

---

## 6. Comparison of Network Security Threats

| Threat | Attack Vector | Who Is at Risk? | Difficulty to Execute | Ease of Mitigation |
|---|---|---|---|---|
| DoS/DDoS | Excessive traffic and botnets | Websites, servers and network providers | Moderate to High | Moderate |
| MITM | Traffic interception and communication manipulation | Individuals and organisations | Moderate | Moderate |
| IP Spoofing | Forged source IP addresses | Networks and internet services | Moderate | Moderate |
| DNS Poisoning | Forged DNS records or responses | DNS resolvers and end users | Moderate to High | Moderate |

*Note: Difficulty and mitigation ratings are qualitative and depend on the target environment, attacker resources and existing security controls.*

---

## 7. Recommendations for Network Administrators

Network administrators should implement a layered security strategy to reduce the likelihood and impact of network attacks.

Recommended practices include:

- Maintain updated operating systems, network devices and DNS software.
- Configure firewalls and network access controls according to least privilege.
- Monitor network traffic and investigate unusual activity.
- Use encrypted communication protocols such as HTTPS and TLS.
- Deploy DNSSEC validation where supported.
- Implement source address validation and ingress/egress filtering.
- Maintain tested backup, incident response and business continuity plans.
- Conduct regular security assessments and employee awareness programmes.

---

## 8. Conclusion: Three Key Takeaways

1. **Visibility and monitoring are essential:** Continuous network monitoring helps identify abnormal traffic, suspicious connections and potential attacks before they cause significant damage.

2. **Secure configurations reduce attack opportunities:** Firewalls, encrypted communication, DNSSEC, source address filtering and timely security updates help protect network infrastructure.

3. **Preparedness improves resilience:** Organisations should maintain incident response procedures, redundant services and recovery plans to minimise disruption when an attack occurs.

Network security is an ongoing responsibility. A combination of preventive controls, continuous monitoring and effective incident response helps organisations maintain secure and reliable network operations.

---

## 9. References

1. **Federal Bureau of Investigation – Internet Crime Complaint Center (IC3).** Botnets, DDoS and TDoS.  
   https://www.ic3.gov/CrimeInfo/Botnet-DDoS

2. **U.S. Department of Justice.** Individual Pleads Guilty to Participating in Internet-of-Things Cyberattack in 2016.  
   https://www.justice.gov/usao-nh/pr/individual-pleads-guilty-participating-internet-things-cyberattack-2016

3. **National Institute of Standards and Technology (NIST).** NIST SP 1800-21 – Mobile Device Security: Cloud and Hybrid Builds.  
   https://www.nccoe.nist.gov/publication/1800-21/VolB/

4. **Google Security Blog.** An Update on Attempted Man-in-the-Middle Attacks (2011).  
   https://security.googleblog.com/2011/08/update-on-attempted-man-in-middle.html

5. **Internet Engineering Task Force (IETF).** RFC 2827 – Network Ingress Filtering: Defeating Denial of Service Attacks Which Employ IP Source Address Spoofing.  
   https://datatracker.ietf.org/doc/html/rfc2827

6. **Internet Systems Consortium (ISC).** CVE-2008-1447 – DNS Cache Poisoning Issue (Kaminsky Bug).  
   https://kb.isc.org/docs/aa-00924

7. **Computer Emergency Response Team (CERT/CC).** VU#800113 – Multiple DNS Implementations Vulnerable to Cache Poisoning.  
   https://kb.cert.org/vuls/id/800113

8. **GitHub Engineering Blog.** February 28th DDoS Incident Report (2018).  
   https://blog.github.com/news-insights/company-news/ddos-incident-report/

---

**End of Report**

3. **3. **National Institute of Standards and Technology (NIST).** SP 800-41 Rev. 1 – Guidelines on Firewalls and Firewall Policy.
   https://csrc.nist.gov/pubs/sp/800/41/r1/final
