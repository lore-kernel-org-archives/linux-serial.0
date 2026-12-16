Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409664;
	b=LFiqS7FLWdT2O01iTfvSi2MaGKZR25TevgoM4MPObjcY7A0VJ0FpiJeOewvvHr75byTk
	 JqjVt+sD6U1I5t+1367Bt/3J5z1uWHbOvirJ69STxBNhn4mQNUfTC773sQpxhn6dBzw/V
	 B33S069UEnAo17LPqwBo7GgkoLkxEsP1AaupjAXkNIAmtmzvWzNUo0wjkge1mmqafAPLl
	 LWCYQbozcZ/5nNHntomd0Hmzw+hwOjvsY06jTmOoDJ/Hg/bT0MAqmwGLrsvqQGHeFy3+T
	 RcExCIBrbqu2QW2ZbzTEpjRwk/IUX34Hqi3dUYcspUph5WGAWusZ5m5HnNraJ0uSXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aEkkQVIbJKs4541O2uRB49DsThCkGlFwtKZykYjIqAs=;
	b=lvf5fN3E7YkYbJffB4284DbonetQzoTaMp/D1j88W0MRPp1r3ooZZY8bpyKdCO9cny/H
	 jA2VJzXPrI9iDLOrRmjtZx/30eiVyB8YWbQZJlKp2NPJmG54u3bG/JGXq/btAcyeJK6Mq
	 atX2DYG0Ta2+UbbLMgjXVXuF32xvRupAkFi8NEaBzAkogMpi9hw8aZG293tBUQQtoJsln
	 Hi0tjFz7vu1A0QkL/25QTudxn6BPnuepdvp5F2cw7KETGLXldqLtrqpMcSnAMK4fziCeX
	 B+KTkR922tnJPY/ymgHjrZ40tMe8pfFde29RMFxC6+smc92S6WZvpDx2FhKdSwB5EfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHN1zmLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E13606A32D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHN1zmLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2041F01566;
	Wed, 16 Dec 2026 08:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409664;
	bh=aEkkQVIbJKs4541O2uRB49DsThCkGlFwtKZykYjIqAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mHN1zmLN+DLCi1w4JMRMFvl0K5ndT1HoK+zWSu34Hmt2tqeFvThmMC/mIEeYghurT
	 fwzlfv7bOPlaEyMLnKXkX4ACpFNswx6swTf1VHPhblJznXhFQSjL8atf8Z7tI4Pnjx
	 uoObHNJ4opBa2CQefkNTsYsjQKn8OIGoPz7B4bpZVZe51tlgPQjvHwBe/R3HcjRG94
	 M6vyMdYjQUkr4ru0Q6RF8ybli4vC0CFOYrutASmh2PPyZcIo8WvXRPDoSEs/l26vmK
	 Ne7Rz8qgkSx8+VzASngYiNTsYqQ1d6TFmy75PL+C1n2NALYd+B/femR2RrURZiz+Yi
	 myvSr1k4XLbVg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 14/19] serial: 8250: use guard()s in do_serial8250_{get,set}_rxtrig()
Date: Wed, 16 Dec 2026 09:27:16 +0100
Message-ID: <91bed23fd3f660f2eb462eff877b0d368feb404b.1797409533.git.jirislaby@kernel.org>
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

do_get_rxtrig() and do_set_rxtrig() are only called from
do_serial8250_get_rxtrig() and do_serial8250_set_rxtrig() respectively,
which merely wrap them in port->mutex. Fold the helpers into their
callers and use guard(mutex) to hold the mutex for the whole function
instead.

This removes the helpers along with the temporary return value
variables. The mutex is now taken only after state->uart_port is read.
That is fine, as the callers already dereference it unlocked and the
sysfs attribute is gone before the pointer is cleared.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/serial/8250/8250_port.c | 31 +++++++----------------------
 1 file changed, 7 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..9642d0a56715 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3001,29 +3001,20 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
-static int do_get_rxtrig(struct tty_port *port)
+static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
 	struct uart_8250_port *up = up_to_u8250p(uport);
 
+	guard(mutex)(&port->mutex);
+
 	if (!(up->capabilities & UART_CAP_FIFO) || uport->fifosize <= 1)
 		return -EINVAL;
 
 	return fcr_get_rxtrig_bytes(up);
 }
 
-static int do_serial8250_get_rxtrig(struct tty_port *port)
-{
-	int rxtrig_bytes;
-
-	mutex_lock(&port->mutex);
-	rxtrig_bytes = do_get_rxtrig(port);
-	mutex_unlock(&port->mutex);
-
-	return rxtrig_bytes;
-}
-
 static ssize_t rx_trig_bytes_show(struct device *dev,
 	struct device_attribute *attr, char *buf)
 {
@@ -3042,13 +3033,15 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
 	struct uart_8250_port *up = up_to_u8250p(uport);
 	int rxtrig;
 
+	guard(mutex)(&port->mutex);
+
 	if (!(up->capabilities & UART_CAP_FIFO) || uport->fifosize <= 1)
 		return -EINVAL;
 
@@ -3060,18 +3053,8 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	up->fcr &= ~UART_FCR_TRIGGER_MASK;
 	up->fcr |= (unsigned char)rxtrig;
 	serial_out(up, UART_FCR, up->fcr);
-	return 0;
-}
-
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
-{
-	int ret;
-
-	mutex_lock(&port->mutex);
-	ret = do_set_rxtrig(port, bytes);
-	mutex_unlock(&port->mutex);
 
-	return ret;
+	return 0;
 }
 
 static ssize_t rx_trig_bytes_store(struct device *dev,
-- 
2.56.1

