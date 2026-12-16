Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409671;
	b=uFBVheAk8yf/zgYF9SP4e+C7N4wdZPAC3W1N5kyhHdQK85U0rPJWlLd6QCbS2eZB47mx
	 I3Kprllww3RWf+83AZ/byGLFvDZRtCeETexa3byfaTgKXL4SYddApAWRPiZmTPPUEcKMJ
	 X17E+YGtTmNRcsb6aNy5by9Cpe1BJ/jU1oScDL0do7a3PgAf8y+R13y+SL09fFfUAou6+
	 Q37CzbyuHkm1cmE8wP094qyPypbsvhn4tUUBqicQYGsuFf56laUu8nFNiRhQNxMv0UD4c
	 MRbl84r5QPbqDM0URWp64sfV91IqvN9ByePrtvMzQmjZ9meocnu7YLV2USTn0AnUcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/wEx+nZC1H0i9Y4/89nlVogjGR7xCiootPcJru2Rz6s=;
	b=klyFds91l+U5JuZQru4t4NUsfLzIegU1VaD3cSwqt/SX2xHcHl2p5XF0b0ri+IQxIYTl
	 gHDPM/q570ch83tchVja1eYa8eYZMWPo4uL0KfmvvurpRzyrT5JuFmROuo/PH76aT2r5F
	 EinxFSAW8VwaCvkbNNWtbPlAoE2ODciLKa+INIxXlJrwZRNFbu7aEf6jkj/G3rLwWcFo0
	 izLgWfxKEiL7Xom9lj9hiYYcuNscxzvwzy5U2P2ruU/0rjCc9O8i9nG1jKwdhcaOUpIOZ
	 0xob+kWMaAVh1VGTK0JO/uhbk85e/dfffDkLaG0BiyZ+ZzIUX9WZRi/hSFdxQK4Ig5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GRM5/1B9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC447606A321
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRM5/1B9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37241F01565;
	Wed, 16 Dec 2026 08:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409670;
	bh=/wEx+nZC1H0i9Y4/89nlVogjGR7xCiootPcJru2Rz6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GRM5/1B9dsBcdfMeO6yaxhC2exPtzTkKteDvFqp5XINC0JlGVgHaec4WWQ+OwPTeJ
	 4mXMKOSMxGMzotoUHwbPw/qEES33sYUTmUqXM+1XtbpusERsOjOovFHqP1ANmU38ua
	 h9+jLwLmDtpqD7VbZpNSJTOUuQn4fguRegpkREHnaSFjP+LYVDqut+iSuyZXOxkZLm
	 yHK9FIM6hOh+ajVL37Vk7A7tKYz4iQ36YTMQxDgNcEk12FEffu7xVJ/uPUVzqIbhZL
	 GfVYgGH2WqMxM81xC0h+ub22L0FGLat5+6DnTGdFezpbdeaBVwO/XSTJd+qeZaDvQh
	 1jiHz5/79XEEQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 18/19] serial: txx9: use guard()s
Date: Wed, 16 Dec 2026 09:27:20 +0100
Message-ID: <dbd58f459e3f1e1389394d51a8b3e7a61dde3cc6.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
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

Use guard(mutex) for serial_txx9_mutex in serial_txx9_register_port()
and serial_txx9_unregister_port().

In serial_txx9_register_port(), this lets the function return -ENOSPC
directly when no free slot is found. The rest of the function then no
longer needs the "if (i < UART_NR)" block and the preinitialized ret, so
it is de-indented. An error from uart_add_one_port() (which returns
either 0 or a negative errno) is returned directly too.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/serial/serial_txx9.c | 45 +++++++++++++++++---------------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/drivers/tty/serial/serial_txx9.c b/drivers/tty/serial/serial_txx9.c
index 5b574ed276b2..ca7695663b49 100644
--- a/drivers/tty/serial/serial_txx9.c
+++ b/drivers/tty/serial/serial_txx9.c
@@ -960,9 +960,9 @@ static int serial_txx9_register_port(struct uart_port *port)
 {
 	int i;
 	struct uart_port *uart;
-	int ret = -ENOSPC;
 
-	mutex_lock(&serial_txx9_mutex);
+	guard(mutex)(&serial_txx9_mutex);
+
 	for (i = 0; i < UART_NR; i++) {
 		uart = &serial_txx9_ports[i];
 		/*
@@ -975,6 +975,7 @@ static int serial_txx9_register_port(struct uart_port *port)
 			break;
 		}
 	}
+
 	if (i == UART_NR) {
 		/* Find unused port */
 		for (i = 0; i < UART_NR; i++) {
@@ -982,24 +983,26 @@ static int serial_txx9_register_port(struct uart_port *port)
 			if (!(uart->iobase || uart->mapbase))
 				break;
 		}
+
+		if (i == UART_NR)
+			return -ENOSPC;
 	}
-	if (i < UART_NR) {
-		uart->iobase = port->iobase;
-		uart->membase = port->membase;
-		uart->irq      = port->irq;
-		uart->uartclk  = port->uartclk;
-		uart->iotype   = port->iotype;
-		uart->flags    = port->flags
-			| UPF_BOOT_AUTOCONF | UPF_FIXED_PORT;
-		uart->mapbase  = port->mapbase;
-		if (port->dev)
-			uart->dev = port->dev;
-		ret = uart_add_one_port(&serial_txx9_reg, uart);
-		if (ret == 0)
-			ret = uart->line;
-	}
-	mutex_unlock(&serial_txx9_mutex);
-	return ret;
+
+	uart->iobase = port->iobase;
+	uart->membase = port->membase;
+	uart->irq      = port->irq;
+	uart->uartclk  = port->uartclk;
+	uart->iotype   = port->iotype;
+	uart->flags    = port->flags | UPF_BOOT_AUTOCONF | UPF_FIXED_PORT;
+	uart->mapbase  = port->mapbase;
+	if (port->dev)
+		uart->dev = port->dev;
+
+	int ret = uart_add_one_port(&serial_txx9_reg, uart);
+	if (ret < 0)
+		return ret;
+
+	return uart->line;
 }
 
 /**
@@ -1013,7 +1016,8 @@ static void serial_txx9_unregister_port(int line)
 {
 	struct uart_port *uart = &serial_txx9_ports[line];
 
-	mutex_lock(&serial_txx9_mutex);
+	guard(mutex)(&serial_txx9_mutex);
+
 	if (uart->iobase || uart->mapbase)
 		uart_remove_one_port(&serial_txx9_reg, uart);
 	uart->flags = 0;
@@ -1022,7 +1026,6 @@ static void serial_txx9_unregister_port(int line)
 	uart->mapbase = 0;
 	uart->membase = NULL;
 	uart->dev = NULL;
-	mutex_unlock(&serial_txx9_mutex);
 }
 
 #ifdef CONFIG_PM
-- 
2.56.1

