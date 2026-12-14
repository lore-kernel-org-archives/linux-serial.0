Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224765;
	b=ONoo6cBsayHTntsJg5im9yP69d2LUqz5aeyqNIz+3YFPDlt8hnM3CHeuDeBJ3mTnPNIy
	 Fb4G6SwHAYj9NrfXDJk+7p8B/I44DRqu7zVdbcDzGx0V37dqgEVTsjoP+UqPJC7gHIYpG
	 /AEpKPXVvpVr8Lcq10uFXpRQZ+jfC0wbm0FKY1pYssP4wxFuvcpqdwGsWdj/+sU7iNoPt
	 rs6GxM/MCCudldOlXOUnZr3fSlhJIqf0TSqpSQyGfo6p96jEWlfA53L8+P9wvO4FMNopC
	 qqkbaBal2OXlABarhLXZe663/0afR43Ba+ZcJwZKHqDHa7xQij3g2yXiS51EJLfpvxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224765;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=;
	b=ysEXK/2Z232Fq1vMB5FhHX9tSdvapOxiDATZzApP4IoUfS4RHGdBCuYQsX2ICriKEEko
	 58D+s3eFIftbuwgOisz/P2fbqtGPOZ4DT7X7dfJcOjVdpreT0XwbM1U9ctg4eD+Gv6vU+
	 dlryBa9/SMjvWGGKfVq0P11d5c26yIzudd5tcKvn2aq/02gt0OU6kNlvCIaj1NZPfrLsD
	 ZlizCI3JDUzZL0fMEZjnyeLrUs/8mPJs9wprn0/qPv2Ze5ZLJH1t8YCpzpiEldMS2yLG9
	 0dX9VwaQOC43q6xmc5hFmI6Ql0U97Z0ylMINiYn+4qlW0wmW/7Iawz2zK6w8umbEpnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXKz9YzS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9660A2617;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXKz9YzS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224765;
	b=YqmJjDRad9vbaDVYWhQ3rgVjg+02mndxiPCXcOiDyaQQaaGwz1ybpA3B4uSZGEvXpRex
	 HMkd3EpRPRuUcgNjW9FoAmmWfIsbyeRlrwSo8j6KedGw4iKz5PNm/opZHrQ3cAUKWbXwc
	 oc0d7Wi6U/CjpRiCMHrQz7rgjCh3/Qv03AAIEJFgKNCfKXqFP+le3OI6ueyuMq6fSmXWr
	 SxrPRoRefDoy/dD3f1gk/VbpxeITdZ7Es/RnX8OJkBime+2LXN7bcwtdFDPWi0Kvo2b+f
	 TJq9KXW8sr9pP1EDlch0xT9TD8+Jg0hEtp85YnQgLa2Q/ESt2NRGjvI7+p4m8hk8Dtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=;
	b=L48YrGJNm1qVF3tVWp6juahsFm4bHznGpjyym667r5uVHWB8Q4eG/3F812A79E6EKfwU
	 LumcBJ2jmNJKp1eQVRFqf1h5QpBSfZI9ZuEJ1YMAyvvvc8Hy3t5HBuDm7OgbLDEwyQiQm
	 QZjcyduo+7xMAkEjE91EMEO//Ai5opn+Ta0vQpcFC67OsBF14ZuLR7SnJrpuOHWBiZqxv
	 dHqv3ptVfV73T+KhbPSmIZ/d3zoWWjY2wueupVBrCfvGESxPexHDBQt2T4eh9ZESu6UVg
	 U88/kFKVH2fXadvNWnwLQo8mozxnP9odvssfMdc0CcYgDrKvmbhsFIFNiMrR0qKaRxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 629C71F01579;
	Mon, 14 Dec 2026 05:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224765;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BXKz9YzScBO1szD8jICcQvEQd2oBOAfNAyf5htff+XIXDoAXmsCH/8lD40oQ5Ufga
	 pzbXM07HEWynxcpK7VjXoAVBVfuFKQ4i5eaqMrtHHWKZ+67jytaB4/4qHfCFGzJdrI
	 8iK5GMPZqV7gIhqrPkyKO4iIsaaZelLXK98asJHhXstwDuKrTzDGTJ74IeK4SD9zJw
	 juCym2W3Bgu9PPXd8f+3/xqTkAI4DNeuzjyDt2ub6DUKrwA6FNCEzLXNcF2DCAJgeV
	 IdG3yRlGm+sobvuKNUcjWHj21viJmhZhZ7YN3MCaCdr4KvaBqaFtV7sbj/n9C6w7nO
	 KYq2AbNpxBN2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E25253967;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:04 +0300
Subject: [PATCH v11 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs75xx-v11-9-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1079;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=J9GrnGX6ZppaMRa/VOl8JLgsMHhZoC0M0mgwU5KD9vg=;
 b=fwkgMefMuCY4S3qLFBCT+Rh+O0WDioN5LfnizY4Ab1mJn/OyGfPfieo7unBtsTJQEfBE4vDWj
 dtjzHjOxIOGCtocnGZY8ll9DWrTXzZHEScdft2NDgNQSDfJiTW0cHjy
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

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

-- 
2.53.0


