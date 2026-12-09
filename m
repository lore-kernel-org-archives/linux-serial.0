Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843935;
	b=Ir1lSywRjsDbnjygJwtXSET/fnfz6Ng4oEW6RCmk5rc5YrlIpJdC7hYszZUe9kStsydM
	 a5Epwn4FLOfQBdZLTgYlv/X4JJ057LIr4x45G0YmI0IKOwKVcSFJ3PJHU+xjWL9vl8hop
	 xRgVRtgGe3A18S6220EzP3LXbS3bwgslFOCWpF3cu9TKU5Tb0BP9e8agYGd93yiHPS6i+
	 8O1Ob3/AOXwxYHjkFZlZ6sRrUW5mjz5QebmB5W7p2SruV2qzi+Np0oHK3tZzqUNxljrUu
	 0kIfFwkWco2Ruh1iDnI3MXHolnHeO/if3AFtltH3xTTj4Mp5XiQpKQcMgu+jT0/G94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
	b=z6U4zjQUCMPJEoLInRSBkvx3l6OZ6wY8/+VBJtXJiZGQuDRdmXLHsrRB4UEK/prndTJT
	 WxpG8PZOPXzdDqZnGG75Nv42IpR4Lj6WBnLU5iygEXhUe1s83Jn4Ts8L25n2sTVM8JmCG
	 Vcs6ob8ydIKkrvNcqdAwfGbmo2UZ3nfJVo9/K5fRei4tCwYf2JvsEdgHrEG+KbLaRGpBO
	 xVPinqHNTwjl7w5bUwQgAQWsJFvItILsRHD3VXSxyBqdhNMPASkw1bUoW/cz9sEvNr9UG
	 +KcMF5/lDskl04GEZCSRzTGE0ydev7lWtkpUdETSmF1Nu7elcHCuTt0EeYhzrkLCGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C76606A6A5
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C76606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO1Vd80Z
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff917a861so11436941fa.2
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843933; x=1797448733; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=aO1Vd80Zxb04/HSafBHXExZ/sOrIChaJNOI4x1AZrTPIeQ0BMaxCrwxsevA8u3CkNX
         HRFgvTyxTNaHWReJyphsGwrjtbTbvpGU6n7do3Yk5dr2eG2dJDbwq32bKv4gSQMO78Rk
         81bMWwHl71hcmpvQzeEwHMj505Xb+DLZOnkpRRqCmEwGFJetOpaAwZBwMeONVgC/tXDI
         QQTtQ8luBGD9+Ah7GDD4LGqSGzLkU4e4EM8hBOeTWf3McOURST7KKM7mWi6xKx8yZd0Z
         VtNhsaSn8F1cXNAdvRE1N0OqUKFHZTFYEQn3ni4m3oKNanB69uVLXfo/FB2UC0P5e3mK
         AX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843933; x=1797448733;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=lGd1PKswsZooXb6mtb7pEwE2jUoBTJqO8kq1yM7b4Ts+XPD9AKNgFW8yMcdZoJdn9n
         kcImf8ILfRY072HFp96ta8RetxiGErKANtIOC1TPXtegbqdjOuuZN7bqwOJ7PuIs1awF
         +U6lTva1VsYPFCj9xy/8/jBZJGOGfg47+wlaYjb6/Ptkd6Rl2jaCsNbumFS47EXzQheW
         FHKEWOM7aW68zjo3JG394GpCEJiSdkJyzhfeE4W4BtrIH59eZPVU1RIU/MPVr2XkyZha
         JAWKIxDf/V6F4nNcTsT+PDAOUckSWZWQf7vx/0AwvBWRwOA6Y8HYswmAvU+a3mOKCeyl
         XUgA==
X-Forwarded-Encrypted: i=1; AL+hErFn2+syv2QnRb1w5B065fHr8gy4baOcx/55SviN1w/5+PbopZsIoSdaL5gAnCa1t797S76h1AB36dirA5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcYCs6Vr7DCRbL6WF36gcnmb6zs+WsC904a28qxQGOth+AVH4r
	A7qJhpDOFksDsDMw8F+lkyz+IqROXcUPbAxrFVGV5/N0ERsQ8DBmenbv
X-Gm-Gg: AZFdTZfuT4jQYec3Y9LB0V2zxXGL8xPenekgFjDUhnkGxHw/tk1cZCQDXWiGdv5iu7M
	Z78VkrIdItCPbkzUbPhRgNWGTT/w2nezeKxv3OBBThfiYmsZ0nL+zZ7Sb/SZhHGGAy1FBdkWXZB
	u9QZQwZPb0Vlvv1B6Qr8l3F2Y+eCLUxpghoGKoBzp0f9Z9m2pftoQWCloPkecOVY1b+mrFX2O7K
	5yr4oJ5JU9I3wKLOX471hNJg9AbECE4erLHha58CBOT2pMkkkCbVZnClG5fAA0jPeOWATwDijwO
	R//FlhcDrrN8gFrwsalrTMF+Z/wYwwzTMjXayqxGM4XOQ0AmhjTzwJw4yLyqriF7Stv0AmPkviB
	0sUiDgFFwF4K9484Q+bJJdsSNsGsShnZpXomJEhUq0hMHMMOr7mPcOZ/LAS8EsUsLOZNc2KDwdC
	HGnRo7O3IfuG5AlaIj4nBavn3Bz/zr0+taNR7E3t975kIPGf2wTzF0/CpEr/+NhUPMUtW/0bUwB
	H1YasrXoc9+r4nGEbKuhQZjx8/455TkY0LrYdJ0Ogu7zoPdNYkklmN34uYSgzza3yZNBGIHBBVa
	wdzfRsD0OP7WLHMmVqWEBg0qHXYsclrVgviJqCO5ew+4CM2M2nuKjlBMwVGEk4WZlgklISn7/Gf
	1
X-Received: by 2002:a05:651c:41d7:b0:3b0:2bbb:e7ee with SMTP id 38308e7fff4ca-3b0447bcdcemr8680151fa.6.1796843933224;
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a08bsm5666281fa.7.2026.12.09.11.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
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
Subject: [PATCH v10 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
Message-ID: <20261209-cs75xx-platform-v10-9-157c730d7a41@gmail.com>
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

Enable the Cortina Systems CS75xx platform and its UART driver with
console support, as used on the Securifi Almond+ router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..23f14435998c 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -45,6 +45,7 @@ CONFIG_MACH_BERLIN_BG2CD=y
 CONFIG_MACH_BERLIN_BG2Q=y
 CONFIG_ARCH_DIGICOLOR=y
 CONFIG_ARCH_EXYNOS=y
+CONFIG_ARCH_CORTINA_ACCESS=y
 CONFIG_ARCH_HIGHBANK=y
 CONFIG_ARCH_HISI=y
 CONFIG_ARCH_HI3xxx=y
@@ -396,6 +397,8 @@ CONFIG_SERIAL_FSL_LPUART=y
 CONFIG_SERIAL_FSL_LPUART_CONSOLE=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR_CONSOLE=y
+CONFIG_SERIAL_CORTINA=y
+CONFIG_SERIAL_CORTINA_CONSOLE=y
 CONFIG_SERIAL_ST_ASC=y
 CONFIG_SERIAL_ST_ASC_CONSOLE=y
 CONFIG_SERIAL_STM32=y
