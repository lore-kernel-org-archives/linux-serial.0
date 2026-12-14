Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224764;
	b=xXiNaxbeQb5WwW/Z320VqzqxMp3HoaIyhfhxe1lcHCMdE3fu4i9vxDFOzFaVe747YuY9
	 B+vmRl2JRVmXNrX1dZfctqA6nvlm9EgVsSWWl81+GYp0pGYn9MFoqpL6quXyqMgWqNemd
	 1Xe2GhOxR7WcK0lw8PusgyU6GHpPEzOLfmEfc6uMOH5+N6Gc9+SjrdE0tf7jRppGyi27C
	 pkpCuaWdfHoWURm18OEW+hlnpEjrShfLHxLpxksjv0JemS1Q8vO1cNaSd2c34EZDtWAdV
	 TMfvUlS8CoUMoBFfAYyn4LqvuUJXiNkcTdwNDswwsR3NxkmwxipdKEClBZ7HT1jfdxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224764;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zPSR+XxwFzBKfyL+RjLJWqOOGJ3Sf04qHH64xXalsl0=;
	b=TMBwJ1aqvWv49K78AS4N4lDaqetZW4AfRPciqDsmBMyNQdvY7gDQyhvK480lg0nGV6zH
	 vB+IXFOG+eX7fKW1+gTaHxHK87qyKLIZspVBjc/TL0NPjUeDfWlxaAa4gVqiRr18Gjgwo
	 OD7/CGZyHAsHYl8TNB36L8n0GPSX9kiOv6NcPV5hLMiWPYqn/njbKhVhM46u6fU7DUQ1U
	 8629MTB45/yxwHUKmqzeu7ps+KoXzuvREdM7FLVgEsXiNKyw47wLfNQDI+1NKG/NyJ4Li
	 31bruJRsc1T/QnVQ4sqpDlQB1VGlgAC+/jJggLjgloM3+N6E6UUZBvuf0HkIx1UyNiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYNBQgQv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E869F606A688;
	Mon, 14 Dec 2026 05:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYNBQgQv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224763;
	b=0chlBObsUGboUaMeSOPDS2TLnwags8Mbs4jnB7FPgRwQCKENGU8nqF2fJ+3mWy0d5vlH
	 PL9WF0REiL2n/af3jDOe71D7YL8LMIFpUhdm8F8/3DIzM2aqjQJ5gFHsZDhXld1D7jkZL
	 PuNIbvSNAJ10OYgbn/IMGImjCu+Pj9MklJmxaXumJxkeZZg613Qg+MMl3kIcm8DyEL065
	 l8I+zZ5pIuMyhY4pt2r5nr0Rxa0R9vrTB/Ft9NWPXKnBP0poqhKl2VOb8M85LOht+8QzU
	 0rYFgkH9jSscCHJHRB5d96gmRdbrMf4y61XMtJhdPNaAwBMmguowXsQana492vn9UUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zPSR+XxwFzBKfyL+RjLJWqOOGJ3Sf04qHH64xXalsl0=;
	b=sEyeMKgGGjXERRLqF8fFLELmntxIfEgVBJqmqjgBP1ufT6q3YKCJdEzttCKrJPNEXvZR
	 W7HCrnAyw3Jr9IWIZ63+CJe2/diCCdmxA9arMEpdSYbs7/kB0UcwEi20z2O0Ja1OYo3Ab
	 D7UYRjyhVMCTnAQAyRywWmeW/JoFfUjp9+Kcy39N6M7twIQa9Yx1wBdw7RZXN+bJ33B9/
	 zRgTZT+7mMrN6Gs6Nnw7iYedvdReMqfijqDA4Ca6o2WWNBmzNjAE0GB8OJJ/WQ0ixozpV
	 ET72GvTFU7phLZS3sus14vwtr6PSGCWKMD8og/5F6mkHZGFTTXFm6B6Fd9A7qI6qmuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6477D1F0157A;
	Mon, 14 Dec 2026 05:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224763;
	bh=zPSR+XxwFzBKfyL+RjLJWqOOGJ3Sf04qHH64xXalsl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fYNBQgQvQz3tukfYo7Ir8XdQtzARz4CMO3q/7jS3FVHtnXJAUwMIQkGMSZUK/tVDa
	 i6r7BfK587UaQpaY+453hXO0hxOgaiEXH7hNT7bgGkJbprTuB3sGA6p2EBLcJVDKu1
	 tWk8Jn+hG0aUQwDJGJFtxCBy2nMXwXNsdMxd0CrMXHS1VpLVCc5WK0wzxG19P5tVjn
	 DT67QYZYhY4ItonW3YCGi8SSFUG/7I0bUoctZM8CfEMVXGe3IeKiM6pVY5lmK6IODS
	 2pEWdG/Bh+CR4yRktqcJbR+92s9exKwB3L6shrkNEoY8AcoHXkaD7GUlvqF067QX1i
	 csk28pNB37zKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 408FE5396B;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:05 +0300
Subject: [PATCH v11 10/10] MAINTAINERS: Add entry for Cortina Systems
 CS75xx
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
Message-Id: <20261214-b4-cs75xx-v11-10-982af5114756@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1130;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=whlON16OjDOhGzhXX7xUWtUElVFQGBFZ25Gwulbadbo=;
 b=f6pZr3klYl7pTML2pBCzXXcBzhkAmekX2ghDbhfyV57YIt30I1N/dCQ/WBQQo4tbLlIW7qyPc
 ke5tq/CyPVrBAuoMYHfVGZIxSNWlp+OXFwYeZxJxkdB5yYOyz9LG/Rl
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add an entry covering the Cortina Systems CS75xx platform code, device
trees, bindings and UART driver.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..71ccdd702bce 100644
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

-- 
2.53.0


