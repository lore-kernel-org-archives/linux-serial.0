Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655057;
	b=bsSTiNmKP+EtlxPOqT4T9+zZOnJNmCF3Q0sZKxf5fvdl+gifJW+s9urzBp7pCP5qsowj
	 7lfV9ztDURrTCTA8XQ9UfLyNFb19NDqDI+/XvOVnQrG/xB49cpQxoEDIqxuVGGGluehSJ
	 f6XOHLoVyn0P/H1cKgNRfFe7Y8jMdwzg9BO/OhatlLvO69bY72BIcLv7rX6Od2P4hPaFh
	 wvopFTnOz1uZ1T/659Tdw5xQ/INlGiVCrPkHboKPpMzbnJudJF5zwSwGop+1oifLbKtaQ
	 Y1GDfCEbNQCo98qo7mewEE0TndOC3o2ZSV+6xnXgewycc/URsRo/xPuPA8RFxs+VjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655057;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rG9fUmlTz4+VQD8KLaOcAEZiyZebEw+H11i/bllj3HY=;
	b=rDdhCIXb9vqyrLpCBlkpcq3ehzSjnLLuuyTmSA9WNl9rmX1snhCB8MnSZTkKM6/tO5te
	 RvJT9LZvlfd40COhvNktCTVTGOWzii5fxKghNhcCuScQnvXBUrw3sO4uSbYKSYrKB6Iu0
	 wigjNhNZKfcQ/8ZdsgZ2PYaJXgK6YPzqLJtVcfXA4YLvl/FUCu/KkARncvkm4o/Y9A83v
	 /f5XKmHvaIHpLwAN9w/IRIjCQ7DvF/ltZ1BDscVRS/B/y4/ywRxmJLJbGXhoxk3b4JLNA
	 E+8fokbWfaiwgH9mZ7gFZpzsuXniZRcVt77+LE3Fv7mMVqPWqv1mZTlCfz8ch7RF1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9A5606A33E;
	Mon,  7 Dec 2026 14:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9A5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xaYSK-000000007yR-2KVP;
	Mon, 07 Dec 2026 14:50:52 +0000
Date: Mon, 7 Dec 2026 14:50:49 +0000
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
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 4/5] x86/platform: Add MaxLinear Lightning Mountain SoC
 option
Message-ID: <c99c951c1657d78188e25b099a8a48c0ff60a0ff.1796654085.git.daniel@makrotopia.org>
References: <cover.1796654085.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1796654085.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoC family, with the
URX641 as one member, is built around Atom Airmont cores and has no
ACPI. Its U-Boot based boot loader hands a device tree to the kernel,
from which the local APIC, the I/O APIC, the HPET and the CPUs are set
up by the existing x86 device tree code.

Add a platform option which selects device tree support, for the
device trees of boards with these SoCs to depend on.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: no changes
v1: https://lore.kernel.org/all/82c44d45fed5c0172ecc31080823b8af4b3c12d6.1796234065.git.daniel@makrotopia.org/

 arch/x86/Kconfig | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 58dce0b66179b..3967a31a32cd9 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -577,6 +577,7 @@ config X86_EXTENDED_PLATFORM
 		RDC R-321x SoC
 
 	  64-bit platforms (CONFIG_64BIT=y):
+		MaxLinear Lightning Mountain SoC
 		Numascale NumaChip
 		ScaleMP vSMP
 		SGI Ultraviolet
@@ -588,6 +589,21 @@ config X86_EXTENDED_PLATFORM
 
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
