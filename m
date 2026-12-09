Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843938;
	b=hxXHbcxqqfpAhKeUTzWYgthlxwdVIvkp6YNdhkO3rP42WL8Ir3GfWi/yz5ND33K68pKS
	 MJTuIjzx5N8p7s98bhDPi9iKXnbQLezWzLy1oUvcksfliUEaB0XGlRTm1Sa82OzBsX7P8
	 PqVaO1NgYx6oejn4r0ppHWOs+81OiY+7emW32av97c6iRysOr1CsjSYW62/1cEE9ncHTQ
	 JH+hFtcDeBnrEzMPAKQDAFRuw6MNnIT1vTWYqntatsxLw64+JLELgA/lfiX1RneAChgYK
	 fA5MD54CDxXSAAlPe4AKz3WvPRBeZbBnrWZT5auDVtblOj70iAA6KzSX7cea5FHHQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
	b=x/v+ZINUdvVgPj+YgMdQA4PzrbmhjKcEYlVeFaKm5pfJ3ncsVRyoPaLdaK2YPYKvFS+c
	 uAvOtpzAqSTaiQZzZvWtr9Y6cVbpyt4KScLqsErRCtyWlDJ4bo4ZKeRl6O10vEe0nGOJD
	 F5SqMJRVP3oh2py2u/Lw7YV7r5Z0Xm69RVJcnosOj+orfzLHYv7giTZMFmRVPzS9Mv0KZ
	 NEfg8lH/H7c25/7q8CWt6Zh66c8qFqg3RXlLdi6iRJBW5ifSKk34kJZKwhzPwylqqN4pM
	 kENJQVO8Xu1yVbgjDmGe8ECg57taH4uwOlg6Dr7jr+48w+PKSyI+e8+xu+3Ii3Dps7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64AC606A6B7
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64AC606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1149833e87.0
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843936; x=1797448736; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=Rpsfz07vRuhoGvhvst+KJnc9Ly4wsxRn1YwKZtY5n3QufgrJaxgk+mS+Hbb01VuJg6
         oUE7X78wwJ8rPNLR6uWsBaob9McHx7OwOzubT3TSGh20gwsqxr3c9QLOhfVcZnxKRkG8
         K+JlbDDk+yCAYto0nhWe9lF9Wb2FzLKd7yoWrn6Wz0pjA6TRPF0DoL+yWN6yLE4QG8QB
         b5wTP9qmqdDhuNfRc5e9PnYdIaxEAirltqbE9RRWC6kTBy1ZwYZ8O1CS8ocLNY9ZPkzy
         Yzgmvevva4Gy9wFIaUn5e7ZYzIof+Ju8GzMN7yuTrev9KmoJ+Dy9W1lJN/b9vIwtXfEA
         EssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843936; x=1797448736;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=CiXJ9+O7nZknDjjDOW/W0fdMbQ2v5spx/V5OaW8Bmtk6VTSS1p4WPTDoagcW6ynodV
         Omniaz4y5DsQqMjBV+MkdmTApuUhMQvUOUfWYihD6fppS05cuL1rSIijYmdGPgg26gsC
         6ji6uoLknLxdF095iEWabQ/e2NNIvEsJj1aH9SSDCxtvGd7DtclvdKkaL9SRzGwFLjjD
         r4tQmgBXDR42Q995cIH4qklhBWs9CHRXkt1AnbTVLf43nNi2tTgBftBNzZ7FPH5Ee+I/
         WvK/NuBkU/E0EJ4HGhOZHJ9OhlSdGJSnBh88hje84A1B0zHMOMBOWxdymDm9wMjdL6Xs
         f3YQ==
X-Forwarded-Encrypted: i=1; AL+hErFynuKvW4gIraefC17jN3VSy+MWMzVT5/tvz4f/T4qV0xvycxt9qGYPQQV1T1vVdEbsYA0C2eok2KQTbxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeiK3hcn+SQREGaG4QkH1YUGbXxBFStWZIkNQK/hN2Qaqrgqe1
	PrDEdhZrTUfUHmAV0XH8Bh0fcYECbeVqnc0qtnney08FLNtHwGg4Geqj
X-Gm-Gg: AZFdTZd/4HY1USusGX1wcXntMfzaCq8DPc1KVS5+OS+s4nViY6aUz9HljN+cWsMZXN+
	aeJECo/jyzj1kAYMhjVx9TpuWOug81FvtqVmpl2tCtY7C0kHzSND25kJS6Xu7JnYW1sPsnHdv89
	Mc7rpDwq69W2zDsU0ZbZ5QT6eZTESkAJOfvOm4bqoYqAjZefIVdjaBTyfZKdg9x31Sp3FJWOzhF
	w/GlFVa2zLfefCeF/Ld7OZd4eGI9X3EaqCptqA3fSUELdCXl494N4aTZDLclWbf/d3RWJp+Kzjm
	Cjr4nFdjtO4J8zuCWzFJ9DIWowmJcvtVqLGQWbM8f6DtMXQKH+y0yGZSeeY4cJxv+y4T7WKZ+Ah
	2+eI+SwVpCxfqJPmnwQlrXR7Hs55EoQwe/GYj79Fm41BSfXfTCYH3U2JdBNxIrJU4aU6lrX+4Ag
	IYFvZLk/HauADFaII5kgVDRLjVlYOtbwr1Sn5eq1lMuGF826k7Y04FVhRRvbAmsFzDGjf3pI4fu
	3ULwx1/KOpcPOyccrw4YsQMPEzwLiDW1KnKfVdwj4fusCSX6hFiihncSaTnb6y878L673OPhnfm
	uMAKFe+IZS6NRfXUi8gqPcr+/74JzyQr+XYO/WYFyWAj5sca9oIHEfHY
X-Received: by 2002:a05:6512:31ce:b0:5c3:a6fa:4f27 with SMTP id 2adb3069b0e04-5c3b49f4f60mr965517e87.8.1796843935752;
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c8desm6093041fa.10.2026.12.09.11.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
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
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v10 10/10] MAINTAINERS: Add entry for Cortina Systems CS75xx
Message-ID: <20261209-cs75xx-platform-v10-10-157c730d7a41@gmail.com>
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

Add an entry covering the Cortina Systems CS75xx platform code, device
trees, bindings and UART driver.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..83d0a528d425 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,17 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS75XX ARM ARCHITECTURE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/cortina.yaml
+F:	Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
+F:	arch/arm/boot/dts/cortina/
+F:	arch/arm/include/debug/cs75xx.S
+F:	arch/arm/mach-goldengate/
+F:	drivers/tty/serial/cortina-uart.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
