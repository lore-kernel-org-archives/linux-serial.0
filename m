Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720934;
	b=weNzslBTbW6YRFBYsbnKWlr1OATSApZbEjDosMluJb9RkvZk1EqDtbgL3+bGirOScY1q
	 y63z69T3bckmExmPUwPuVaItwf8S1Oh5EQuyALqWFEIvbMlCD1zcIU9PDfJLC5WgQY7qJ
	 dSCL07V5k6r/ybD31fycynvmRkcrGOr+jPGbAJEnxdjubd/PkzHefEqf6s8noEWGEJBFf
	 IstUTm5tYdSyp83gGcblHfOVSclC1wfnLGP1lPVXGRhgFyf0yPDcqHHh4L7xI5Dieq8LH
	 NPzUMw8vtwSr1JxwMvxrKvnwKXLo3Cxjls7eznN/CTxcSvuFaLgkd2A76lX5AD4GLbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
	b=x7jRtEFsCNSRakgfOrQLpT0YII92gO4gKDnwteXQ1pVVkm7XCuLH374NDOXM0wG28Hoh
	 GKDd/NBwPGk1ivUi54noy60pqrUqsjIMcCwb/7/idvcFf8yPJ4IUTRms9ujxyKpYopugp
	 9GlQ2kzXuYtDl9Qt0ZT361UVHad2Uf19B5xVFDXQ3OAnyZQwa397S3O3ADMip5MPeUOsA
	 t1Ds8CeJAmx3i74MtdZT7shQXUhGZHQvUC9SjMl2OGGT4nvAA8X7hutskf+oTT+lqxIzP
	 vZinF0W+qfIxwMO1pwtqRBx/sZL1ak54NsjqHOO5OlB6nLmOCDZxh696w8+01/9nPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=G3gXz4Di;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679B0606A680
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 22:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679B0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=G3gXz4Di
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so24762365e9.2
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 14:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720933; x=1798325733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
        b=G3gXz4DiGxDASq6N3Yuikl1Cairzt1REWXp8zQb5wOD2CB26eTjfpnnYQuWJFJi61a
         oOtuNHOx0GE+tCWxCa5voizis1t2NzFFBGCwpsQC1MpDcfoQO2Q06u6GgYusku6lybEv
         z+TaQ55/ApsYNbTItzUod31BZAmHXFIV48i7xs8X7bduVAxP4lDvb55CeYBDy/YQYz76
         6LO8qKa+7y/PCIdEIqyScmOzhuwx8ANy5VbzJ0D48O2ThgY3wCwp7QEUoIxPME8mwMYo
         Asm+MZj6TY3ukz73ZK1xExU9OI0cf5MUnn40UUJvSf1K8lS0M2in6SePexmIT/E3qUJ6
         DA4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720933; x=1798325733;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06Wdc6Z9f4cJbQ5g2PfS+lQtWlpwlWj027paTDQk5fk=;
        b=0LKEd91l+8huQ1TwzvFlLLsD+nYUKjGZ6N1xza2CGV6OBwEdqObxDGA59TVp0+6X4P
         ov0ANQxyVXSsSpiVFH2lGtxp72vUM78qE+ww35BT90OuYRE0Kl+f9JZ8NVbgoNKB0eSH
         IXAE5RyuGj8NIwBm2oEQxULQG2XvY2cP780StQgcZkTN2gEXl7I5iQlhkLvYY0HI03ca
         9RoOtm7bIhHvGKDewOxMACT9UracMCedhNBZmDIHjLXkVO7tg7pRZ0vcPprqhxTV/+Tm
         Jyn2NJDNe3cBLMdMB2FEVS1JiGPdz3Y/mW8rD2jOa/WeQlH/zNIwXY0F/SZUETnqxVWI
         AkpQ==
X-Gm-Message-State: AB4q+uFDHpQTKp/5PDPPP9/+dEhlWBuzRz5EaBUXue0si6AWNbqV5UCr
	/4VifeX35TgAYFDOCDT5nyJxu7D1lpVDZOa2Aq3NzaqQXunYQiIsJTVvGa4C48N/d8A=
X-Gm-Gg: AZFdTZf6mY+g6vQqVpDZQdah1w/nCzJTvtnzu9GQ/ugXEQ8DCpleVTu2WjYW/OF1Ijd
	Kz2zHNLTrXEV2txh55hbxbDzchCZr3/U3iBkZ3PD//+Zp9W/lbJwxb+OIxZKfNa/IJWhqYI9sX5
	q1ZDlLhImOCMY5GYAQtj+NnvK4KyMeRdP37owgdpuWQYJ+zTHz+3uBoOL8n/3TIbFXFooxT1ivs
	vDn1OifVjZo6yxZ4s4s7BCIvC3/nuM0tp1JrxNUPrNAXhQB4IwOsWT4L6eUqJfVQq+yLop4z24p
	e6v8tJdHZJe707CvQCwZSoj0CpzpKA6EOgue7duI6PeHwronAM+eQDjUIdRTkQsivsjygkAYNPa
	XJ2VSqkEgDqMk+XCCuRvVoNXIDutK+JkDXTY4g6dbYLbHjxJhZVZcrajBInmIe3GdUo733abs3e
	Xbmo9f+UTXuqzXuMsNfMC78O1lJ/pEg0NQbRhf3cqMxVMLT6faL3NABXqji0+9ORYehisvwxzjl
	+oH6C2AA1Pw0wNJcCVPthhpRjuAysBCGbkWIDtAiavsM2PXdAZ6AgH0Oqq2JUCHVHeIElb7kIvG
	4FlslhYGi0zPIvCH+/RfMWAsG+BculQ8nEr1kTZbA81Py3MlKxPN3UbxLnEMrCGvIwsTO8lInZL
	MCfm9ZU1EtXJyv7aAOhdv/tSelPX6F/Y7v5nLHb45SuZsen8kR9vEUJRa7KV67ZWAfxZQ0g==
X-Received: by 2002:a05:600c:2a8a:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdb77576e9mr14286195e9.29.1797720932678;
        Sat, 19 Dec 2026 14:55:32 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:32 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 2/3] serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
Date: Sat, 19 Dec 2026 23:55:21 +0100
Message-ID: <20261219225522.14866-3-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

serial8250_set_afe() sets UART_MCR_AFE whenever CRTSCTS is requested on
a port with UART_CAP_AFE. MCR-based auto flow control acts on the native
RTS and CTS pins of the UART. Since commit 4a96895f74c9
("tty/serial/8250: use mctrl_gpio helpers") the modem control lines of a
non-ACPI 8250 port can be GPIOs instead (rts-gpios, cts-gpios). The
native pins are then usually unused or muxed to another function. If the
native CTS input reads as inactive, hardware auto-CTS stops the
transmitter even though the CTS GPIO is active.

Set UART_MCR_AFE only when neither RTS nor CTS is a GPIO, as
omap_8250_set_termios() already does for its EFR-based auto flow
control. With a GPIO line, flow control falls back to the software path
of the serial core: uart_throttle() and uart_unthrottle() change RTS
through set_mctrl(), which drives the RTS GPIO, and CTS changes reach
uart_handle_cts_change() through the GPIO interrupt that mctrl_gpio sets
up in enable_ms(). On DesignWare ports this relies on the previous
patch, which clears UPSTAT_AUTOCTS when UART_MCR_AFE is off.

On a port where only RTS is a GPIO and CTS is the native pin, CTS moves
from hardware auto-CTS to the software path as well, through the modem
status interrupt of the native pin.

The problem was reported by the Sashiko AI review of v2 of the last
patch of this series, which adds UART_CAP_AFE for XScale UARTs [1]. It
was found by reading the code and has not been reproduced: I have no
board that uses GPIOs for RTS/CTS on a port with UART_CAP_AFE, and no
in-tree device tree does that for an XScale UART. The change was
build-tested only.

[1] https://sashiko.dev/#/patchset/20261214133342.69714-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 4a96895f74c9 ("tty/serial/8250: use mctrl_gpio helpers")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_port.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..b12aac3d1fed 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2717,7 +2717,15 @@ static void serial8250_set_afe(struct uart_port *port, struct ktermios *termios)
 		return;
 
 	up->mcr &= ~UART_MCR_AFE;
-	if (termios->c_cflag & CRTSCTS)
+	/*
+	 * MCR-based auto flow control acts on the native RTS/CTS pins. Leave
+	 * it off if RTS or CTS is a GPIO: the native pin may be unused or
+	 * muxed elsewhere, and an inactive native CTS would stop the
+	 * transmitter. The serial core then handles flow control in software.
+	 */
+	if ((termios->c_cflag & CRTSCTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) &&
+	    !mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_CTS))
 		up->mcr |= UART_MCR_AFE;
 }
 
-- 
2.47.3

