Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266469;
	b=fncwn4PY50scjQ9OD3SLSyNz7hVlovwGCjgf4Gi0uagL5NAwA7OlL6CCZBW9RtwSqyV5
	 hFvzuxEJiQLgR6wNkPnj1yrEzR3awOnFQyl8BUSWWm5h0hobPG9AuugiB5CLbv6Dxs75G
	 0F+jxYn6BHLQcKIVZgbjJvFVGmucMy7uDKv60DJnpAXLyyBsAkEFy5uFCFeYkrbyIx1Kw
	 XM1JA5msyJLPBTS1S+lU3Ga6Orkmbp8FLe6sBAQqx838AFj+RjERWqJ5DaZ4bwby+bvKa
	 MKqqOsFc8RNJslhnfJp/Xx1jA1K5NKIVfrOYs085heVHIHkO4V1ta56QAL7xoXtRrJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266469;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWUUJ7c7wWj28DVQcv4WGLjdIxYHkUDCN+UJrKCGQtA=;
	b=jWGs7YA8gEqK9cexm9NFTwcpNom1zO0upGn+hz8Kp/OpOl4JMpZZvEg3SuHAC1tuIv2v
	 YGgaxHDyPaVTUqjDCGf44MjOLZdY5EukKF2wUmzxhibDDqHXSkl16w2peVjrREYBINJfp
	 jAAUWNF+sEEIx1klBZ0UO9RbEjAQV1Zm1SYiufboUrfkFg24LTjCe78F+zviBXF/lFx6g
	 FPR8iXicNT8lhRZG/Xw8JEsHVatAngr6ZesS3hLmkk60EUeWISRxkCXZ/lkPcvxP/6TgF
	 6bWE/Sxr0gLKPoR/03K1vinAYWYddqxui8pNo7gto8Swln2P4g/pxFp0D0FWvlZypkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXp2FJJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D22C606A31D;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXp2FJJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C251F01565;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266469;
	bh=sWUUJ7c7wWj28DVQcv4WGLjdIxYHkUDCN+UJrKCGQtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXp2FJJ5S6luPfDqAikOiigPMMaznEk4hMKbd29Y2B+AQwMElBKSizwDiqeU/xe8k
	 fczrWoGBzNdOfxyS24coYB+dQPJyU62WZugjdNs7VIz1dr+A4hGC2dXglfHRmtjq4b
	 Q53W3noN7YKB009f9gcXl0foV/euNrlJH3FNZD7rQvijxEFECIpwn1mbUMehfFZGWp
	 nDYxZmj+y3QG5N+/UZQcp2FiH0S4ngZo2SY2uhaIJo5dKIeG72vu63cQzBnRSLDIzG
	 EJlpC92+YzXHf7OUztLSX2k0AQhwHbRgI+9Q05rEBjjN0+WnE0We3zfoEyhA6hBBHo
	 PBUHnqkDgBQoA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd96o-0000000Brqu-3XPd;
	Mon, 14 Dec 2026 17:41:06 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] tty: tty_port: release ldisc before shutting down port on close
Date: Mon, 14 Dec 2026 17:38:40 +0100
Message-ID: <20261214163841.2828495-2-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214163841.2828495-1-johan@kernel.org>
References: <20261214163841.2828495-1-johan@kernel.org>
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

For historical reasons, the line discipline is not torn down until after
the serial port has been shut down on final close. This means that every
TTY driver currently needs to handle calls from the ldisc after its port
has been shut down to avoid, for example, accessing powered down
hardware or use-after-free due to restarted I/O.

This issue has been worked around in serial core by checking if the
transmit buffer has been freed under a driver lock (see [1] and [2]),
but virtually every other TTY driver is still exposed to this race.

Fix the race for drivers that use the TTY port implementation by tearing
down the line discipline before shutting down the port on final close.

[1] a5ba1d95e46e ("uart: fix race between uart_put_char() and uart_shutdown()")
[2] aff9cf595518 ("uart: Fix crash in uart_write and uart_put_char")

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Link: https://lore.kernel.org/20261130114616.31927-1-25031212351@stu.xidian.edu.cn
Cc: stable@vger.kernel.org
Signed-off-by: Johan Hovold <johan@kernel.org>
---
 drivers/tty/tty_port.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 4ca4796d1309..61d5f201cacf 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -632,9 +632,9 @@ static void tty_port_drain_delay(struct tty_port *port, struct tty_struct *tty)
  * @filp: passed file pointer
  *
  * Decrements and checks open count. Flushes the port if this is the last
- * close. That means, dropping the data from the outpu buffer on the device and
- * waiting for sending logic to finish. The rest of close handling is performed
- * in tty_port_close_end().
+ * close. That means, dropping the data from the output buffer on the device
+ * and waiting for sending logic to finish. Releases the line discipline. The
+ * rest of close handling is performed in tty_port_close_end().
  *
  * Locking: Caller holds tty lock.
  *
@@ -673,8 +673,11 @@ int tty_port_close_start(struct tty_port *port,
 		if (port->drain_delay)
 			tty_port_drain_delay(port, tty);
 	}
-	/* Flush the ldisc buffering */
-	tty_ldisc_flush(tty);
+
+	/* Release the ldisc */
+	tty_ldisc_release(tty);
+
+	tty->closing = 0;
 
 	/* Report to caller this is the last port reference */
 	return 1;
@@ -687,8 +690,8 @@ EXPORT_SYMBOL(tty_port_close_start);
  * @tty: tty being closed
  *
  * This is a continuation of the first part: tty_port_close_start(). This
- * should be called after turning off the device. It flushes the data from the
- * line discipline and delays the close by @port->close_delay.
+ * should be called after turning off the device. It flushes the tty port
+ * buffers and delays the close by @port->close_delay.
  *
  * Locking: Caller holds tty lock.
  */
@@ -696,8 +699,7 @@ void tty_port_close_end(struct tty_port *port, struct tty_struct *tty)
 {
 	unsigned long flags;
 
-	tty_ldisc_flush(tty);
-	tty->closing = 0;
+	tty_buffer_flush(tty, NULL);
 
 	spin_lock_irqsave(&port->lock, flags);
 
-- 
2.56.1

