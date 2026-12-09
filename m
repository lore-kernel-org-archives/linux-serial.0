Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843924;
	b=fOFQCXCrthYXNA/vBiI7WsepMv0F9NLzIL1bz5W989yjPmwnpgOmibXcPwp8Ka//CaJC
	 YDJdT3nKwq5iuLs7i9yu5gLKU7PX9vrjTo1riOsymzHjChnxtjNBSzGlQYwleRyEr6330
	 Y9JuSpyN7C0jRYe9+uMo37gQJafUA8gjzQlU9D/CpjJO2/YzchNSpJH+ygRIfPpRqZ6uX
	 78rt6lJX7DVnORrZRQ2QZxu7orVqv7OnJxeImosx3RmaG60i8hLJBp8S9rSuYhCyPgLYd
	 M3KIPSmMaM8m9+tx11HgNYvcRnqD3m3pCx1SMUZqQdmwcTU4E8hUHqfJEwyf5K1g8pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
	b=f4vyXr5ZZQHaOt3vdsNDLXsYeFL3kdr1l4nRdol6GV9cs76oM9gBPOVdQPa65/J6wKZN
	 zJrcYQHPyPXtBy4dG8uIZAbiiDqTjui4RAQG/xgnym7esSZG4UkVTB3aFY3y/S95WRGa9
	 83oivJqOhVx8wKvkwsXR35fgPkab1JYn/7fWSV7f3chZ5ukNZKJQ589B2rgr/fYs2XQsu
	 8ufnsCdmTxm8j2yjH9Dnzmzf4z7ShB1KI7dw8svtSL17ZxoxXGk69ZfFMy4uLgp/z16DJ
	 g1q5j0eU3tMIUDQhkPBt6eU+pdNg3DegBKZzaPgTGrQBh8gptrdiRpodgqooPREdw0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnBqonO;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F51F606A69B
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F51F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spnBqonO
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso11175721fa.2
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843922; x=1797448722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=spnBqonOPXbbEc6wMIfZivYrFqeVjE4QZAVOCU1E1lngVQ9nuJGsZyhm2KZFtNp4qJ
         kFHTXQCPvFu6sp1NXjNFYIt8ewkoOqIpBchSVV9YKfxXQrKy0hs87WMwsisj5AZ165AY
         tTZZzlbl6QUaXByNoMQlSQwG3OyTJOpXyqyuJbTliIRdolOXkTsXi9mo+a6+3kP00Qzm
         Vo8by1qn4W2tOmVpHGy0WO5biD3PWn2vZxFWXxFeX5Juvj9TULdl27APATGB1P1YgOx3
         cQaV5eFxMcVpoxp9V3fch3fTVUO52KfcZWXq08kkdNl+bTwYGpnkFRVi7SqegUdTrZlA
         Lbgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843922; x=1797448722;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Llictjab5f/B5nE0ERAtE6YTAJb5kfSgBdK7i4T14GU=;
        b=E5GBiCS98EI6juR2g2pCHqM49nc1mjryjGlphX+dUFZuxfq1fj0YB0S80NCfMl6ud4
         3WYHfm5K05jJQ+szE8qn3FKHBqyfOeOSwEkpWQ1xU/oy8bqiHClU/WOUjIWdmUNGmoM/
         OqsmEDxPCIyHvFJbZqwxM1elAbLcLbMLQ+MhdCm9oBP8uig3h1IZVGeqUzdmhTyjk8ei
         HxerVzo/t76zkleWiggjEIDRAmY/Lyr5+h6kjto3I6NVK+7LSCf1ZGA+AWL3a2O3e4e6
         HIyHZcHfQL5UNWtiDYYO/ugbWylVrCinzG8SyJ+ZaFpPwYzsjaEnSM8WK3VT1E+D7oT/
         VOrw==
X-Forwarded-Encrypted: i=1; AL+hErG726HiBQN3fJRjxUzY7BqXyVHxfIVFqdAJ9SDjJoAM0+M88pMFPIZ7GKVdICtoGd9gLowHgXyrWt2l0zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNO2wKw1SS3VUW0f7A7qCl90uPNTKIpo61SpkdmlzCuQYIcJK/
	iYodcjpW3R7s4cYQPjB8fvFH9wemZ55G6wYFUO6MiMzwFdgwotgtcEup
X-Gm-Gg: AZFdTZd3xqOdOa2u7om9Njf7q3loQ0HE+EBPfJwEyzKM19CUcTCu0J1MbCFgusWnAEj
	5o6u/0YmGtnJ3QBq5EX29iljSqftNKbABPmt2iGc7S+k98L62sv3xOjoKdqiSOTCCzaOgjOwDTe
	yZFg+k36zsQ+/g1UPAKkHB1YM7vuy+GLKymU/aRwOMImykqB4IuHB+/FYCJfXg+ddGduQ7YE58N
	Ufa9QmCwb+IJpDuswby4Oq5v9dLY/3p8ua42BtI4xslonhio8m43jQrmPYqNn0kkS1wykWZjXv6
	3U+3BeKDfLH6YWlccsFV4SZ1MPLBbr/FgTslQdEg0MfeAC4IJtTjALTHedYd8l2emDy+NjK6Krs
	dTbCIfndVJXz6FjY2eeh/9Y04b7WOJ5dFGJc3JGzUkkpES4C85YS4MouWHLH3fEgZiC5sWg66Zh
	JDLGGTODjf7Q1yZIhbNC/RcxN52KwGK21h0NnIZxsKb3diBNH7DkpFRiYAnmZTpTn7EZVXdeLBC
	DtRd+4Eh4ktdxNKsRXpodFLJjoCPZru8X/7EuTSG4fRoVNXdzVStWMLW4qWb7Kqgc0oWT+GeVEa
	iMxZ93CvVqbVXia02zkjAOOkDn9x/1SquVoZevQ/pN+ef0SOF2Eu28U=
X-Received: by 2002:a2e:bcc2:0:b0:3b0:3f97:daf9 with SMTP id 38308e7fff4ca-3b044a6f23cmr10865361fa.29.1796843922244;
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0458775cdsm5833761fa.30.2026.12.09.11.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:42 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject:
 [PATCH v10 05/10] ARM: debug: Add Cortina Systems CS75xx UART0 support
Message-ID: <20261209-cs75xx-platform-v10-5-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add low-level debug output through UART0 of the Cortina Systems CS75xx
SoCs. The UART is mapped at a fixed virtual address by the generic
debug_ll_io_init(), so no platform map_io is needed.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/Kconfig.debug          | 16 ++++++++++++--
 arch/arm/include/debug/cs75xx.S | 37 +++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/include/debug/cs75xx.S

diff --git a/arch/arm/Kconfig.debug b/arch/arm/Kconfig.debug
index abcf14f10276..c43fe288b981 100644
--- a/arch/arm/Kconfig.debug
+++ b/arch/arm/Kconfig.debug
@@ -308,6 +308,15 @@ choice
 		  Say Y here if you want the debug print routines to direct
 		  their output to the second serial port on these devices.
 
+	config DEBUG_CS75XX_UART0
+		bool "Kernel low-level debugging messages via CS75xx UART0"
+		depends on ARCH_CORTINA_ACCESS
+		help
+		  Say Y here if you want the debug print routines to direct
+		  their output to UART0 of Cortina Systems CS75xx SoCs. This
+		  is the console port on the Securifi Almond+. The UART is
+		  expected to be set up by the bootloader.
+
 	config DEBUG_DAVINCI_DA8XX_UART1
 		bool "Kernel low-level debugging on DaVinci DA8XX using UART1"
 		depends on ARCH_DAVINCI_DA8XX
@@ -1531,6 +1540,7 @@ config DEBUG_LL_INCLUDE
 	default "debug/vt8500.S" if DEBUG_VT8500_UART0
 	default "debug/zynq.S" if DEBUG_ZYNQ_UART0 || DEBUG_ZYNQ_UART1
 	default "debug/bcm63xx.S" if DEBUG_BCM63XX_UART || DEBUG_BCMBCA
+	default "debug/cs75xx.S" if DEBUG_CS75XX_UART0
 	default "debug/digicolor.S" if DEBUG_DIGICOLOR_UA0
 	default "debug/brcmstb.S" if DEBUG_BRCMSTB_UART
 	default "mach/debug-macro.S"
@@ -1632,6 +1642,7 @@ config DEBUG_UART_PHYS
 	default 0xe8008000 if DEBUG_R7S72100_SCIF2 || DEBUG_R7S9210_SCIF2
 	default 0xe8009000 if DEBUG_R7S9210_SCIF4
 	default 0xf0000000 if DEBUG_DIGICOLOR_UA0
+	default 0xf0070110 if DEBUG_CS75XX_UART0
 	default 0xf1012000 if DEBUG_MVEBU_UART0_ALTERNATE
 	default 0xf1012100 if DEBUG_MVEBU_UART1_ALTERNATE
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
@@ -1670,7 +1681,7 @@ config DEBUG_UART_PHYS
 		DEBUG_RMOBILE_SCIFA4 || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
@@ -1708,6 +1719,7 @@ config DEBUG_UART_VIRT
 	default 0xf7000800 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART2
 	default 0xf7000c00 if DEBUG_S3C64XX_UART && DEBUG_S3C_UART3
 	default 0xf7020000 if DEBUG_AT91_SAMA5D2_UART1
+	default 0xf7070110 if DEBUG_CS75XX_UART0
 	default 0xf7fc9000 if DEBUG_BERLIN_UART
 	default 0xf8007000 if DEBUG_HIP04_UART
 	default 0xf8009000 if DEBUG_VEXPRESS_UART0_CA9
@@ -1772,7 +1784,7 @@ config DEBUG_UART_VIRT
 		DEBUG_QCOM_UARTDM || \
 		DEBUG_S3C64XX_UART || \
 		DEBUG_BCM63XX_UART || DEBUG_BCMBCA || DEBUG_ASM9260_UART || \
-		DEBUG_DIGICOLOR_UA0 || \
+		DEBUG_CS75XX_UART0 || DEBUG_DIGICOLOR_UA0 || \
 		DEBUG_AT91_UART || DEBUG_STM32_UART || \
 		DEBUG_STIH41X_ASC2 || DEBUG_STIH41X_SBC_ASC1 || \
 		DEBUG_STIH418_SBC_ASC0
diff --git a/arch/arm/include/debug/cs75xx.S b/arch/arm/include/debug/cs75xx.S
new file mode 100644
index 000000000000..967821add0cb
--- /dev/null
+++ b/arch/arm/include/debug/cs75xx.S
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Debugging macro include header for the Cortina Systems CS75xx UART
+ */
+
+#define CS75XX_UART_TXDAT		0x10
+#define CS75XX_UART_INFO		0x18
+#define CS75XX_UART_INFO_TX_FULL	(1 << 2)
+#define CS75XX_UART_INFO_TX_EMPTY	(1 << 3)
+
+		.macro	addruart, rp, rv, tmp
+		ldr	\rp, =CONFIG_DEBUG_UART_PHYS
+		ldr	\rv, =CONFIG_DEBUG_UART_VIRT
+		.endm
+
+		.macro	senduart, rd, rx
+		ARM_BE8(rev \rd, \rd)
+		str	\rd, [\rx, #CS75XX_UART_TXDAT]
+		ARM_BE8(rev \rd, \rd)
+		.endm
+
+		.macro	waituartcts, rd, rx
+		.endm
+
+		.macro	waituarttxrdy, rd, rx
+1001:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_FULL
+		bne	1001b
+		.endm
+
+		.macro	busyuart, rd, rx
+1002:		ldr	\rd, [\rx, #CS75XX_UART_INFO]
+		ARM_BE8(rev \rd, \rd)
+		tst	\rd, #CS75XX_UART_INFO_TX_EMPTY
+		beq	1002b
+		.endm
