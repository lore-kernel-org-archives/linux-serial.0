Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890857;
	b=GgIUYcibRuRd+ovMnZi7xrkKFHegxQd40jnH2WNHguRRctq6mEZzUG6ZIIPHvmPaqWjM
	 oDpGarteZRqrKe4aCVGgZL6epPgPzYkXuQMohCvd/lUgLXBbUBdB+YX82FLd2k9QGFq5J
	 ivn/QoZm3tG9O1i/0zponnXQgvvFKA8TYkS+6RatcGh1IVyGbVosPSDFikGKgFUayDAt1
	 W0wYrtsRrwkAdf2P5wjoKKiaNyMeT5u68yyJHV3OowwGh3VZeOy8QJK8ecfo1v3H18aTk
	 Il1aqFRYpwy3gLXdkqaaF/+m9bvxNLvicGlYbNvbnJioKn/bjbQxkPzVZLDTli8bdtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gzTaOdRKQ9mkidIyo4S8OzAtI9Gp4gMunOdHEprwpzI=;
	b=utMPFTOxmBITrhd53ovFZzw7hI1hKXZVTNrq8ErwlA65vl9rsrgA5VlWib+qrFigVNpd
	 j8DQK63Uz8eu8rywVMKE1hSxyrve6lfmz0XNn/i00DfDU6j4i7wAeMdiYHEOa2t+UIRC5
	 9G/fUwp7pXJJnJr+4yJTSiQZYYotFDKl5FDweSUcR5eQX9I3P5K5Xt/Zy2VPqXsYINZbT
	 PaHTQSw+1d0auF21j462HdeEIeE1dIYxHUJBk44TaxIOgYjlEBDSPBIhaEKu08H948p+o
	 sIZH+Gxb3K6VFm7E4XXZkPBv0Vdpo+8IoWI8pwGxntEh2xaa15AV/mi3Fxu7n78HHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jy/KWSIP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3395A606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy/KWSIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5DF1F0092B;
	Thu, 10 Dec 2026 08:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890856;
	bh=gzTaOdRKQ9mkidIyo4S8OzAtI9Gp4gMunOdHEprwpzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jy/KWSIPt0LsPVOlYQPMKvuas9szsu3SON+dl+mSxIeoTEb4FCyNZlAHPlWMgJowS
	 aWKXmJ1sv5qpX973SYkEB4/5rLSv1sY6kHn2+d55lp5CB1rjKNmF9AvTFyE3r9p8MJ
	 OEr2ffNjIUhFjh5KHOpLdYyXpZJmgB61XrR8GijjSoPaMwmvvBEdBaS8Z6uqwAqRDH
	 NSEcuHEq++EA8kUT9AuXbPt1fDrj9CUfarGg/XuOb3KNDiVEDQoNu4zKNQZpnLA3Kb
	 cs+ENj3OPC9uOshoexByAwhw7wgsOZbQiBfq+HY9lH/r15AVi6cxkZnTDM1+C4sHCI
	 yZ9ZggcfkFwFw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v2 05/11] tty: amiserial: eliminate tty_lock()
Date: Thu, 10 Dec 2026 09:20:38 +0100
Message-ID: <d14f74d54178ad106c673f56d51b24063753ece3.1796890694.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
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

It also protected port->tty, which set_serial_info() checks before
calling rs_startup() to avoid starting up a hung up port.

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
 drivers/tty/amiserial.c | 103 ++++++++++++++++++++--------------------
 1 file changed, 51 insertions(+), 52 deletions(-)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 6bcdf2e508cf..18445eb29428 100644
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
 
@@ -917,17 +918,14 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 	struct serial_state *state = tty->driver_data;
 	struct tty_port *port = &state->tport;
 	bool change_spd;
-	int 			retval = 0;
 	unsigned int close_delay, closing_wait;
 
-	tty_lock(tty);
+	guard(mutex)(&port->mutex);
+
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
@@ -938,21 +936,17 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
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
@@ -974,14 +968,14 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 				dev_warn_ratelimited(tty->dev, "use of SPD flags is deprecated\n");
 			change_speed(tty, state, NULL);
 		}
-	} else if (!port->tty) {
-		/* closed or hung up meanwhile? */
-		retval = -EIO;
-	} else {
-		retval = rs_startup(tty, state);
+		return 0;
 	}
-	tty_unlock(tty);
-	return retval;
+
+	/* closed or hung up meanwhile? */
+	if (!port->tty)
+		return -EIO;
+
+	return rs_startup(tty, state);
 }
 
 /*
@@ -1232,33 +1226,35 @@ static void rs_close(struct tty_struct *tty, struct file * filp)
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
@@ -1328,10 +1324,12 @@ static void rs_hangup(struct tty_struct *tty)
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
 
@@ -1349,13 +1347,14 @@ static int rs_open(struct tty_struct *tty, struct file * filp)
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

