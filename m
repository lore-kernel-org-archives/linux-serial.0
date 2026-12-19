Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642531;
	b=EourhBvB5JRy2GEqamuRywfZzDWbsqUp66rXTzfky6NUP60WFMkkIXhmJ3O658FrdHgE
	 5ANmtM11zHm8HZ6VbQSjONdRfviRMjolFWcFSiAzmYeaTDGXloCFEPQ7oS10NYbV5/+lk
	 a3Au0ACeivmWp41SOsmjHyAYRcTXccxX0VXA7csTQ/eywWOlKFiZc2Xkxt6We/LHcIuHN
	 tj8mHuGfFQiOOIVoUhG9ETxxdBAj4cPIauGpPV/0CGviDQrcVUVVlsvkrFG90URr5+7MR
	 z36ZreaZBbarFCgHr3uKelabHci1u4GQKSFhMxWihx6qZPqFf3/weUY3V9Gxc31HdLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642531;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4JD9v98CE9qUzvcfqO41+73TqkBj3AN4Qz6TsgjZLO0=;
	b=wC7yrVhWUyZIZZCAqflllkrXXyyhkmeBdBliAODJmRQNqAL0zQhaeAaT/K5NcFmN7/E7
	 JzqGzgkuqyR9kdrI/2jlaR4Lx0VLNOHFbuaFby9ujfS4vfsNJHfTWOVMKtTupiRnSGtIh
	 jSCKtfm+KaxfNk2/dlzNh0/FPW1oE2OVHXNde3a3XsGA/v+RC+jQTII/hnKlHp2T1e/DR
	 LR8vIpnG2wAzKss/lIvtHkK7WANL7NBczWVQ0qSBiQERZ/zjnezUThQ1Pgou9JjB1Ps9W
	 3TemaDA9eVEWHtHnpiv2UdOdKrGNRpTMIf44Uq5f1Yk5BGL0SDqK+S0uzxO3TSvcbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8331D606A32D;
	Sat, 19 Dec 2026 01:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8331D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xehED-000000002zU-3iTk;
	Sat, 19 Dec 2026 01:08:48 +0000
Date: Sat, 19 Dec 2026 01:08:44 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v4 6/7] x86/platform: Add MaxLinear Lightning Mountain SoC
 option
Message-ID: <b5b911eff52f2f49cf8faf7d6f7331ee29e1c0fb.1797641956.git.daniel@makrotopia.org>
References: <cover.1797641956.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1797641956.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoC family, with the
MxL25641 as one member, is built around Atom Airmont cores and has no
ACPI. Its U-Boot based boot loader hands a device tree to the kernel,
from which the local APIC, the I/O APIC, the HPET and the CPUs are set
up by the existing x86 device tree code.

Add a platform option which selects device tree support, for the
device trees of boards with these SoCs to depend on.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v4: no changes
v3:
 - help text names the AnyWAN products and their year of introduction,
   the devices and distributions using them, and states that no other
   x86 machine needs the option (Dave Hansen)
v2: no changes
v1: https://lore.kernel.org/all/82c44d45fed5c0172ecc31080823b8af4b3c12d6.1796234065.git.daniel@makrotopia.org/

 arch/x86/Kconfig | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3e..9f9e334a19c23 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -577,6 +577,7 @@ config X86_EXTENDED_PLATFORM
 		RDC R-321x SoC
 
 	  64-bit platforms (CONFIG_64BIT=y):
+		MaxLinear Lightning Mountain SoC
 		Numascale NumaChip
 		ScaleMP vSMP
 		SGI Ultraviolet
@@ -588,6 +589,27 @@ config X86_EXTENDED_PLATFORM
 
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
+	  Mountain SoC family, commercially introduced in 2022 as AnyWAN
+	  URX850, URX851 and MxL25641 (URX641). These SoCs are found in
+	  embedded devices such as broadband home gateways and routers,
+	  which run distributions built with OpenWrt or Yocto, for example
+	  prplOS and RDK-B. They have no ACPI; their boot loader describes
+	  the hardware to the kernel with a device tree.
+
+	  Kernels for any other x86 machine, including those of general
+	  purpose distributions, do not need this option.
+
+	  If unsure, say N.
+
 config X86_NUMACHIP
 	bool "Numascale NumaChip"
 	depends on X86_64
-- 
2.56.1
