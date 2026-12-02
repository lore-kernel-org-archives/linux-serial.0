Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245086;
	b=4/SRe7J17aRqzNvQEBry7FY5YDGUQiaCJ6jznkcN2kMw/TlvlEQMKObX88dXt7NvBZ22
	 w0TAqsZzbLf2fWz1LVZ4KhW/YfTGp8zVSa4uJHUYXRao1sFVW8HMw4SAIip7vBywPDwZC
	 K6b6QVfjLOrTY/BhwSQz2K8osmxiaDVUSoMO3tC+vu94vWqqq9qFM/k9E5bcvlgiIBH67
	 q9mXEPZx4Ktwq43GZ/CTD6pPJRFm6pm9M49KCE8E36yKgI7K6evQODftCemdsnAnKzyWd
	 NrTzXx+pKs+gKwm/UEQyU6zwWbKf3dWnjkC5/79NVwxqw3z1o7oZV05rQc5+k1HcHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245086;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c53sM0iR+Ye6Yn0A+M/Q0wLdSGfskKrtzKQ9dEew0uc=;
	b=EZ+TTgl8qxfu1+2lTrLdtWs+K2yevqvWn4Ap/uCNRloexC9lVYv34iBV0i/54Z/3iq00
	 +Maj8hkhha9GxWAB+K0mGqmUiFRrkEIseYRt/bDLjbITEsPmqa+XOyBRf192qyYpjRZ8l
	 oz/g5d4sRTvMZMSCpecDF8YOiquJA1EkPBx/4HZ9kMNpy+zTeI1SLyuPNC896AEIKAiNy
	 aBzKNEpsA2Tib2DmBcJOabZUsrXSEmsPSdkx3fqsIUmOkbQs4VFLm5WA+2BMu69OjgwBG
	 87vmftBYnUij8D5cC+AW4ZlRQPmR22N+ISv03rT10zhvwF8eqCTIW5hZEkK1TSZt6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3433606A322;
	Wed,  2 Dec 2026 20:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3433606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xYpns-000000004cg-34bH;
	Wed, 02 Dec 2026 20:58:00 +0000
Date: Wed, 2 Dec 2026 20:57:57 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Kees Cook <kees+treewide@kernel.org>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Yi xin Zhu <yzhu@maxlinear.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 5/6] x86/platform: Add MaxLinear Lightning Mountain SoC option
Message-ID: <82c44d45fed5c0172ecc31080823b8af4b3c12d6.1796234065.git.daniel@makrotopia.org>
References: <cover.1796234065.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796234065.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoC family, with the
URX641 as one member, is built around Atom Airmont cores and has no
ACPI. Its U-Boot based boot loader hands a device tree to the kernel,
from which the local APIC, the I/O APIC, the HPET and the CPUs are set
up by the existing x86 device tree code.

Add a platform option which selects device tree support, for the
device trees of boards with these SoCs to depend on.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 arch/x86/Kconfig | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 289179c857333..97b396d8b1155 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -590,6 +590,7 @@ config X86_EXTENDED_PLATFORM
 		RDC R-321x SoC
 
 	  64-bit platforms (CONFIG_64BIT=y):
+		MaxLinear Lightning Mountain SoC
 		Numascale NumaChip
 		ScaleMP vSMP
 		SGI Ultraviolet
@@ -601,6 +602,21 @@ config X86_EXTENDED_PLATFORM
 
 # This is an alphabetically sorted list of 64 bit extended platforms
 # Please maintain the alphabetic order if and when there are additions
+config X86_MAXLINEAR_LGM
+	bool "MaxLinear Lightning Mountain SoC"
+	depends on X86_64
+	depends on X86_IO_APIC
+	depends on X86_EXTENDED_PLATFORM
+	select OF
+	select OF_EARLY_FLATTREE
+	help
+	  Select for the x86 based MaxLinear (formerly Intel) Lightning
+	  Mountain network processor SoC family, such as the URX641. These
+	  SoCs have no ACPI, their boot loader describes the hardware to
+	  the kernel with a device tree.
+
+	  If unsure, say N.
+
 config X86_NUMACHIP
 	bool "Numascale NumaChip"
 	depends on X86_64
-- 
2.56.1
