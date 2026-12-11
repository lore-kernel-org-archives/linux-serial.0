Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979824;
	b=V0c/5iqlMzJUBg3gfEwht3lPJPjvSzWMgB32ftKIsg7i0KQpl1GqA88KWJ4vCYx2lGuY
	 U9cWl2wLQFgBjGLLqupe0peLx8lhX5vAvNnT3B7jzPi2ullZpn9cxPUbSvc8/qhKKbXV9
	 Ic8UshBmpwXCUC9n8E0beHQ23XnYkzV+BLuEff53y9UeedTrIGRH4dVpd66DB6ZXwIZz1
	 sk94zx7purTYlgxRpvgG8aY6xTjscsDLFPaoeVTQWpifUOF9PPIOHfTVk9JZGQRt881ga
	 bwCGCic3QI+xL3QoOK7H3QflOaknclgWd+4mJUDkEpZ0XYKplfFtVheS4TeY/ukE1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z4PClQKkeqHcka6K1quK4+v1EFsUvOwdafX5mxtxQz0=;
	b=bGUhjxAQtrij4fbWIYwWnEkc0r/ruvVjUGb5OdEx59jOlQobP1EgnHXk62PR6ktr7KR+
	 QtwSSm7VsWUxc1P8hV/bMzrtbGHtlCj7QyQFv+R09IHJaSyDgyH4r61N/4KaW1AK1NSi0
	 RvHD+Wgmuu7ZBccq7RUiwHiaMxBLDJ4yp/WIbl1/IIdkCj7bWURFunRDDv9GQbcw3Pl9Q
	 WHkPq/LXlmX5kDVdlF9lOzcxCdIs9WV/7IhsFI3U4/o+K1GDxzR5XIAJ7sKHnF714V5ET
	 26uuI2u/CBgEwCTAC2QHCYzpPdtaZXOfeP/6ID47wiatoP1n/apUQjI4mYEwbVAK/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbQM0Mnr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C177606A32E
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbQM0Mnr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3062D1F00A04;
	Fri, 11 Dec 2026 09:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979824;
	bh=Z4PClQKkeqHcka6K1quK4+v1EFsUvOwdafX5mxtxQz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbQM0MnrOE2vy4YV0ouJEMXXk1R/SskT2bkvUMGD8NtLaDKDATZEprrB4T+t5I+zk
	 0+gGI8DprwY6WBOJ+WaWvUPrFwpeRZfmC+Y3xJNUHDyZJs4T8hJCPHDzYb+UNGeQvS
	 V5yndAyVJ6cNs4Q6hV5sR9Y1nWTQIZLboBs/fIf8JnFRaVfTxovPSaRqpDZpKOIpTh
	 LSj7WGJF1B5O64ycfR89WrfM8HgblLG41eGO9Eki8DDlGz44ZsKzEturJ7HaLKyKPz
	 Wd8qxnirrLCxiUZYlYDNucXKDbrjfrTcHndBTrqxNwwjJYg2nyjDbKdaQpYTve7Cbk
	 C7hxsjbdaVxrA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v3 05/11] tty: amiserial: eliminate tty_lock()
Date: Fri, 11 Dec 2026 10:03:25 +0100
Message-ID: <f34980f9d7e2dc5b2fcb52f27ee5d02e99d28af2.1796975541.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>
References: <cover.1796975541.git.jirislaby@kernel.org>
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

amiserial historically protects get_serial_info() and set_serial_info()
by the big tty mutex -- tty_lock(). This is the last tty driver using
tty_lock() for its own purposes.

The data being read and written there (port->close_delay,
port->closing_wait, port->flags, state->custom_divisor, ...) are tty_port
properties. Other drivers (serial_core in particular) protect them by
tty_port::mutex. So switch amiserial to state->tport.mutex too.

But tty_lock() served one more purpose: it serialized set_serial_info()
against rs_open(), rs_close() and rs_hangup(), as those are called with
tty_lock() held by the tty core. set_serial_info() can call rs_startup()
which allocates the xmit buffer and initializes the port, while
rs_close() and rs_hangup() call rs_shutdown() which tears that down.
Without that serialization, they could race and corrupt the port state,
leak or double-free the xmit buffer.

It also protected port->tty, which set_serial_info() checks to refuse
a hung up port.

Therefore, take tty_port::mutex around setting port->tty and rs_startup()
in rs_open() and around rs_shutdown() in rs_close() and rs_hangup() too. This mirrors
what the tty_port helpers do (tty_port_open() and tty_port_shutdown()
hold port->mutex around the activate and shutdown hooks). The lock
ordering is the standard one: tty_lock() -> port->mutex.

In rs_close(), extend the locked section over the whole port teardown,
i.e. from the receive interrupt disabling and draining up to clearing
port->tty (moved right after rs_shutdown(), nothing needs it after
that). Similarly in rs_hangup(), cover the deactivation and clearing of
port->tty too. Otherwise set_serial_info() could reprogram the UART by
change_speed() while the port is being torn down, or start the port up
again by rs_startup() right after rs_shutdown(). Like in the tty_port
helpers, the ldisc and buffer flushing (incl. tty_port_close_start()
and tty_port_close_end()) is kept out of port->mutex.

While at it, use guard(mutex) in {get,set}_serial_info() and return
directly from the error paths instead of unlocking in each of them. This
also drops the 'retval' variable.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

---

[v2]
* hold port->mutex across port teardown in rs_close()/rs_hangup()
  (Sashiko)
* protect port->tty by port->mutex (the check in set_serial_info() comes
  from the new amiserial fix at the start of the series)
---
 drivers/tty/amiserial.c | 101 +++++++++++++++++++---------------------
 1 file changed, 49 insertions(+), 52 deletions(-)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 1a5827f5516f..750fd442e11e 100644
--- a/drivers/tty/amiserial.c
+++ b/drivers/tty/amiserial.c
@@ -894,7 +894,8 @@ static int get_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 	struct serial_state *state = tty->driver_data;
 	unsigned int close_delay, closing_wait;
 
-	tty_lock(tty);
+	guard(mutex)(&state->tport.mutex);
+
 	close_delay = jiffies_to_msecs(state->tport.close_delay) / 10;
 	closing_wait = state->tport.closing_wait;
 	if (closing_wait != ASYNC_CLOSING_WAIT_NONE)
@@ -908,7 +909,7 @@ static int get_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 	ss->close_delay = close_delay;
 	ss->closing_wait = closing_wait;
 	ss->custom_divisor = state->custom_divisor;
-	tty_unlock(tty);
+
 	return 0;
 }
 
@@ -917,23 +918,18 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 	struct serial_state *state = tty->driver_data;
 	struct tty_port *port = &state->tport;
 	bool change_spd;
-	int 			retval = 0;
 	unsigned int close_delay, closing_wait;
 
-	tty_lock(tty);
+	guard(mutex)(&port->mutex);
+
 	/* hung up meanwhile? */
-	if (!port->tty) {
-		tty_unlock(tty);
+	if (!port->tty)
 		return -EIO;
-	}
 
 	change_spd = ((ss->flags ^ port->flags) & ASYNC_SPD_MASK) ||
 		ss->custom_divisor != state->custom_divisor;
-	if (ss->irq || ss->port != state->port ||
-			ss->xmit_fifo_size != XMIT_FIFO_SIZE) {
-		tty_unlock(tty);
+	if (ss->irq || ss->port != state->port || ss->xmit_fifo_size != XMIT_FIFO_SIZE)
 		return -EINVAL;
-	}
 
 	close_delay = msecs_to_jiffies(ss->close_delay * 10);
 	closing_wait = ss->closing_wait;
@@ -944,21 +940,17 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 		if ((ss->baud_base != state->baud_base) ||
 		    (close_delay != port->close_delay) ||
 		    (closing_wait != port->closing_wait) ||
-		    ((ss->flags & ~ASYNC_USR_MASK) !=
-		     (port->flags & ~ASYNC_USR_MASK))) {
-			tty_unlock(tty);
+		    ((ss->flags & ~ASYNC_USR_MASK) != (port->flags & ~ASYNC_USR_MASK)))
 			return -EPERM;
-		}
+
 		port->flags = ((port->flags & ~ASYNC_USR_MASK) |
 			       (ss->flags & ASYNC_USR_MASK));
 		state->custom_divisor = ss->custom_divisor;
 		goto check_and_exit;
 	}
 
-	if (ss->baud_base < 9600) {
-		tty_unlock(tty);
+	if (ss->baud_base < 9600)
 		return -EINVAL;
-	}
 
 	/*
 	 * OK, past this point, all the error checking has been done.
@@ -980,10 +972,10 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 				dev_warn_ratelimited(tty->dev, "use of SPD flags is deprecated\n");
 			change_speed(tty, state, NULL);
 		}
-	} else
-		retval = rs_startup(tty, state);
-	tty_unlock(tty);
-	return retval;
+		return 0;
+	}
+
+	return rs_startup(tty, state);
 }
 
 /*
@@ -1234,33 +1226,35 @@ static void rs_close(struct tty_struct *tty, struct file * filp)
 	if (tty_port_close_start(port, tty, filp) == 0)
 		return;
 
-	/*
-	 * At this point we stop accepting input.  To do this, we
-	 * disable the receive line status interrupts, and tell the
-	 * interrupt driver to stop checking the data ready bit in the
-	 * line status register.
-	 */
-	state->read_status_mask &= ~UART_LSR_DR;
-	if (tty_port_initialized(port)) {
-	        /* disable receive interrupts */
-	        amiga_custom.intena = IF_RBF;
-		mb();
-		/* clear any pending receive interrupt */
-		amiga_custom.intreq = IF_RBF;
-		mb();
-
+	scoped_guard(mutex, &port->mutex) {
 		/*
-		 * Before we drop DTR, make sure the UART transmitter
-		 * has completely drained; this is especially
-		 * important if there is a transmit FIFO!
+		 * At this point we stop accepting input.  To do this, we
+		 * disable the receive line status interrupts, and tell the
+		 * interrupt driver to stop checking the data ready bit in the
+		 * line status register.
 		 */
-		rs_wait_until_sent(tty, state->timeout);
+		state->read_status_mask &= ~UART_LSR_DR;
+		if (tty_port_initialized(port)) {
+			/* disable receive interrupts */
+			amiga_custom.intena = IF_RBF;
+			mb();
+			/* clear any pending receive interrupt */
+			amiga_custom.intreq = IF_RBF;
+			mb();
+
+			/*
+			 * Before we drop DTR, make sure the UART transmitter
+			 * has completely drained; this is especially
+			 * important if there is a transmit FIFO!
+			 */
+			rs_wait_until_sent(tty, state->timeout);
+		}
+		rs_shutdown(tty, state);
+		port->tty = NULL;
 	}
-	rs_shutdown(tty, state);
-	rs_flush_buffer(tty);
 
+	rs_flush_buffer(tty);
 	tty_ldisc_flush(tty);
-	port->tty = NULL;
 
 	tty_port_close_end(port, tty);
 }
@@ -1330,10 +1324,12 @@ static void rs_hangup(struct tty_struct *tty)
 	struct serial_state *info = tty->driver_data;
 
 	rs_flush_buffer(tty);
-	rs_shutdown(tty, info);
-	info->tport.count = 0;
-	tty_port_set_active(&info->tport, false);
-	info->tport.tty = NULL;
+	scoped_guard(mutex, &info->tport.mutex) {
+		rs_shutdown(tty, info);
+		info->tport.count = 0;
+		tty_port_set_active(&info->tport, false);
+		info->tport.tty = NULL;
+	}
 	wake_up_interruptible(&info->tport.open_wait);
 }
 
@@ -1351,13 +1347,14 @@ static int rs_open(struct tty_struct *tty, struct file * filp)
 	int retval;
 
 	port->count++;
-	port->tty = tty;
 	tty->driver_data = info;
 
-	retval = rs_startup(tty, info);
-	if (retval) {
-		return retval;
+	scoped_guard(mutex, &port->mutex) {
+		port->tty = tty;
+		retval = rs_startup(tty, info);
 	}
+	if (retval)
+		return retval;
 
 	return tty_port_block_til_ready(port, tty, filp);
 }
-- 
2.56.1

