Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435360;
	b=i3ITx5nxYU6norcWU6raCBh7YCLXx0VvPvVGZ8IgQerTaKqQWvFFRS0ePMX3M19en16M
	 tSuiTPeAwV74i0ryDEc3eNqaSU74OIQouPhylxgKCUmlgowYtH1tPacGoaf7JMW7xac8H
	 Bu/7T3o5NMMRpnGw6M1bEaHALlpwI8ozPEex2WItvnJY9OIhFn0NzuYIbFlO3pmW4wf9n
	 P9C8H+WXWm/SfNbBG+MhKR2IPrmbdAUdF86vP9yR09wr9uqbvjWdn400eEsHeGUbiMoTO
	 JpHsAgqe2lx2lzVT3rH88V5moF/K4vp6wVY1LVgJd+5swCAg9KQdKf6K7KrfZRdxG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
	b=rz51EaxwNC99efOCIyO4qHdjJ43Cx7rw8C54P6WkvSSH2tANpH/mALRuYcSECFUAi3tq
	 9BNUTMnVYeVHSd6UUPAq+dDIMU6JSq5DPp/6QwOJF1GuR9j+HfNR+c1rYynUDqnf91kn1
	 s7C4JnWzSyLukj2Ju0LbANSA1K/xK1t++jadwFhGjb4ZirUTBS5XOAVFYc4L6PRSr5cJo
	 0Qb8m+EWurS2TVOjoMRewYbQyWzwAAbNpb1YOK8bKq0Mm87lzF6Vzb0Fm1zD27x18CpCK
	 TCHMYw+QaVoqvH2C77cZuDRX8TGw+maZJVAMqlc1pIP4G5kUhwnJvkvhlNx90OSKaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZdQqU3x;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D1F606A321
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 15:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZdQqU3x
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so1541956f8f.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435358; x=1798040158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
        b=yZdQqU3xNjbtnnunCZ2wjtWd6N9zj+Wz13D4ZL6MdCvuWd6JThdZoVe2tSJI/PBgLE
         ZweJjuxgOSSgDFjXLbp9DZtH+PXRZ/HABSx9XafZqiMSX+fQPABAcZLI2uzgOgsttOMx
         plp+vM9S4XBsYNBcaBIRpA6q4AMa6q7EoLPQDJRpuQHAsrv3BIsXZTDJki/0+HCWFOgo
         8SzsNDFKCeoPyfjhBmcenmymLLqADoThN8v3VHxuVxqQ2GtYvce1iL4+RcMNk5Ku/Eph
         CFj7agjS0AHJD64mYDEFenyw+oSbGWdvNmzPwOBOVx1GbtOsvEEHc7sw3KiRM26sacY/
         Vylw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435358; x=1798040158;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NLcAVkBFbvVWqGa7IyPpcsTEpEmDPtkSJRsDx/RJUU=;
        b=Z6toGnmUA9GJNfAjLUCV0k2ak6VtnL1PETXii+eACpdJvMw3CkJ8lTMiCSm+30KMKi
         R0xR+aIYwuF4v3W/WT9ASlPy1WSZnidYc7t6sl33+JDCShx2JAZUUH7Vaj7GVUtrNlmM
         SGTWiitu+3MAkAC8pmbztE9Y985SCmL6wKAiWZp8lb/sNM7vG9xv7HeMAsi056AUtb6e
         WIaTAPkdQ8uNLl4Gql+RtjYeHE38VC3680xflat0eenlPt4j1gFc1I+cNr57aZl8GQFJ
         brAWAPer3yXx5mqVkQS9xWUjWnDOXVWaIo5PwZ3/mYePvHfwjQRWul+yLojyjPFef6ui
         9MZg==
X-Forwarded-Encrypted: i=1; AL+hErFR+OKQ77TMX8n6Jf9f7ni3zoXuCSuG8E4Qpp1tS+1yeXVprYYDIh0oeSMFGv2XHPRpG0aEOlbSa683x6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWh91bBJMkFkLgdDd787nXbD2+Jp22kuVMYfhdG4mD7uZc86IW
	VCPKgD7OwApLXxsK+mZj6NuljBSGpDPGNGty414xdBU+Bc+yTI6v2OhE
X-Gm-Gg: AZFdTZdLef2dGGgWABIiIO5M8VgC6EDGRt+6+mkDApyoe30dTbzblRNWQYgUmPH9VWM
	Hi6oTsSHbKtn8qN0JAyPCIgFV5sgP3jkIIdgwfJPlNM/EZ6HWS0mtFAb1yju+lzFX3RO8OD3t1v
	8I+UkkcywxqmMvEMaShFyPrY0QZVAk54QGldByLtQQm/wKPEo3kTOrr9em6GxBAcXGo/YGG4O9B
	4uESYxjTStE3QNkbX3dE9AwujZmu+sZaqavobSMhNHYz48Yp+pFGYaJeplOUGlCvHBOi7E3LhM8
	WK107a7i0ArGllB8al4ewgQcJcv6Dj0Cr+LP6M+cF7MCpi8J3XGxGIlbv/4kYGrsnKh1lyVeucN
	N6SkjXuQpwGhBzUdaTMM3DYmSRbXp9Xi2ikp8DfyyqlzxOGMLV4su71JKoNqpjFoZWrkCMAKcMl
	RwdjsHUCRYa3itrbnEKpAGGeDfIz6DkQobjGZ+fW/O5Fp7VToMm9dmGwruC+nbGI9m/PEFd91mx
	lOkn8NZCC+eUs0YMF9pMVWqRNLiaeBsYxY+jWccA1Yr96IP6ICsJdpqE8A5zhiN+f/7gtLWc/iO
	/XAPtyXE7g2wckGDxvKFBhNY/l1agH32aiNMbyUMu1L0GRk+F3I8AEOM1hNmEdH+j5d9T7bh
X-Received: by 2002:a05:6000:4503:b0:4eb:248a:67a with SMTP id ffacd0b85a97d-4eb248a0964mr2072235f8f.8.1797435357998;
        Wed, 16 Dec 2026 07:35:57 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm1285211f8f.25.2026.12.16.07.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:35:57 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 16:35:55 +0100
Message-ID: <20261216153555.3036905-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver sets some capabilities, and autoconfig() does not probe for
them:

- UART_CAP_RPM
- UART_CAP_IRDA
- UART_CAP_MINI
- UART_CAP_NOTEMT

autoconfig() clears the capabilities and sets only the ones of the
detected port type, so it drops these bits. No warning is printed, as
the warning compares the detected bits against the expected ones.

autoconfig() runs at registration when the port type is not fixed. It
also runs on ports with a fixed type on TIOCSERCONFIG, as
uart_do_autoconfig() always asks for UART_CONFIG_TYPE. Today:

- At registration, DesignWare UARTs whose CPR reads 0 or reports no
  FIFO lose UART_CAP_NOTEMT. With SIR and no FIFO in CPR, they also
  lose UART_CAP_IRDA.
- On TIOCSERCONFIG, the BCM2835 mini UART loses UART_CAP_MINI, the
  Microchip Core16550 loses UART_CAP_NOTEMT, and DesignWare UARTs lose
  UART_CAP_NOTEMT and UART_CAP_IRDA.

UART_CAP_NOTEMT tells the em485 code that the UART has no interrupt
when the shift register is empty. The em485 code then stops the
transmission on a timer, one frame after the FIFO is empty. Without
the flag, __stop_tx() waits for a TEMT interrupt that never comes. RTS
stays asserted after the first transmission and later writes block.
On the Allwinner T113-S3 this keeps an RS485 transceiver driving the
bus: the board can send but never receive.

Keep the bits that the driver set when autoconfig() finds a UART.
Restore them after the warning check, so they don't trigger it. When
no UART is found, leave the capabilities at 0, as before:
serial8250_do_startup() then sets the defaults of the port type, if
the user sets one later.

Fixes: 5ff33917faca7 ("serial: 8250_dwlib: Implement SW half duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250.h      | 4 ++++
 drivers/tty/serial/8250/8250_port.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b43..39d177ed6265f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -93,6 +93,10 @@ enum uart_port_type {
 					 */
 #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT available */
 
+/* Set by the driver: autoconfig() keeps them */
+#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
+				 UART_CAP_MINI | UART_CAP_NOTEMT)
+
 #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */
 #define UART_BUG_TXEN	BIT(1)	/* UART has buggy TX IIR status */
 #define UART_BUG_NOMSR	BIT(2)	/* UART has buggy MSR status bits (Au1x00) */
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90b..308731e4df353 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1080,6 +1080,7 @@ static void autoconfig(struct uart_8250_port *up)
 	struct uart_port *port = &up->port;
 	unsigned long flags;
 	unsigned int old_capabilities;
+	unsigned int driver_caps;
 
 	if (!port->iobase && !port->mapbase && !port->membase)
 		return;
@@ -1092,6 +1093,7 @@ static void autoconfig(struct uart_8250_port *up)
 	 */
 	uart_port_lock_irqsave(port, &flags);
 
+	driver_caps = up->capabilities & UART_CAP_DRIVER_MASK;
 	up->capabilities = 0;
 	up->bugs = 0;
 
@@ -1215,6 +1217,9 @@ static void autoconfig(struct uart_8250_port *up)
 		dev_warn(port->dev, "detected caps %08x should be %08x\n",
 			 old_capabilities, up->capabilities);
 	}
+
+	if (port->type != PORT_UNKNOWN)
+		up->capabilities |= driver_caps;
 }
 
 static void autoconfig_irq(struct uart_8250_port *up)
-- 
2.53.0

