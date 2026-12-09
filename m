Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810331;
	b=fxvNfYB5PLaKU/bVY9tRGErhfmooUznz9F7HmcP4iq7hU/SEnS1YZj+0Xkbswp/eYZRi
	 uTHprYmzTUrbOiev5GtT360gACDMQEH1wzPE09xLXbiWQhfqoZB7exObZGieXDclkbmRN
	 +511v9hku8Cnl85AP67pwytdW/Xq4MdynVshxr0ck/w/sXZBklDhmXOjTvdsGrK44gQKM
	 rCYIBgNX/2egXCYWlcyyPkDvYVRXrhyrFDgxvxw/J3cg84TwgW949YyezfU9ry/7Tdmfa
	 3IPHF5Q58mx3so6qEPd7Dfr9kqSPBOR0XGaTFDO7JcjAinxIsaQVPUcKB6BrRHEP9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NPz5JdDUScMHImeBB8gJnKqbShGwhbmK70gIthU3DNI=;
	b=5eV/ramcJkBa3L2bW4sWoOuYuBLqZPV6plOepDDMRvG9UoT8YMEab4hx3D7i9geLHhfL
	 cv11I+NTYo3JRdaFloTTY4O77MaUx/MPnw+Hn+Pu6hRMLH4mZ+Uxov0YxBMKsdKiYunpD
	 A7PKMHOV55LaQjZvAD5Cdf5uQxfWjaPlXhZSojCLz1F7m2NdRUvkZhwmk2zy/Fyi6m1/J
	 TYCgbZo+Gnp2gOZssZGsV4KTa2y7CHsqS7GB84XDZr5laAoB0g3Oo2X/hNySlE8uwsCaB
	 n++qPQBPAeuIzbFlp+T28i4iNlJj0GnmwCHAruMzxiyyqCAz6XgwY/9qhNMEx+T1NiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9qpgXDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392A2606A32D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9qpgXDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009B31F00936;
	Wed,  9 Dec 2026 09:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810330;
	bh=NPz5JdDUScMHImeBB8gJnKqbShGwhbmK70gIthU3DNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n9qpgXDYKKQ+H1jpq2OCO59WrtBmfY7EkUf5mRerKkVMBdvlwh+REXvV6Q8tNKtra
	 cQK+je7Qq9v1/Taaxpnh9XEm9FxleZ3uxf1HVQFt3Rbs4gf5aRYdH8BuNWTCeEzKjJ
	 RX5hB459UgjDeIen9xKq4LsCMrH6H8cmEwVmn/XWHndqTI6e/LmCkX8CD0EfDbMIij
	 mDY6HnG3qtAKWQYfR6fqb9M2XeqQ6yGayp0GwD+5tTjOgDETBUbFLuB0+pafYWM7F2
	 dlsd/bCu6rgBtAG18yTvurYFVz+jzMmCn+J2XsIx9ZzZDOKKObu0sNA5SDzGc3ZsVk
	 sif1NTesJRs5g==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 04/10] tty: amiserial: eliminate tty_lock()
Date: Wed,  9 Dec 2026 10:58:33 +0100
Message-ID: <14b512c97023671af84cbffdc8a417fa329b71d5.1796810085.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796810085.git.jirislaby@kernel.org>
References: <cover.1796810085.git.jirislaby@kernel.org>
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

Therefore, take tty_port::mutex around rs_startup() in rs_open() and
around rs_shutdown() in rs_close() and rs_hangup() too. This mirrors
what the tty_port helpers do (tty_port_open() and tty_port_shutdown()
hold port->mutex around the activate and shutdown hooks). The lock
ordering is the standard one: tty_lock() -> port->mutex.

While at it, use guard(mutex) in {get,set}_serial_info() and return
directly from the error paths instead of unlocking in each of them. This
also drops the 'retval' variable.

This removes one external user of tty_lock().

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/amiserial.c | 44 +++++++++++++++++++----------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 60f6060b893d..a994d6a767af 100644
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
@@ -974,10 +968,10 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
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
@@ -1250,7 +1244,8 @@ static void rs_close(struct tty_struct *tty, struct file * filp)
 		 */
 		rs_wait_until_sent(tty, state->timeout);
 	}
-	rs_shutdown(tty, state);
+	scoped_guard(mutex, &port->mutex)
+		rs_shutdown(tty, state);
 	rs_flush_buffer(tty);
 
 	tty_ldisc_flush(tty);
@@ -1324,7 +1319,8 @@ static void rs_hangup(struct tty_struct *tty)
 	struct serial_state *info = tty->driver_data;
 
 	rs_flush_buffer(tty);
-	rs_shutdown(tty, info);
+	scoped_guard(mutex, &info->tport.mutex)
+		rs_shutdown(tty, info);
 	info->tport.count = 0;
 	tty_port_set_active(&info->tport, false);
 	info->tport.tty = NULL;
@@ -1348,10 +1344,10 @@ static int rs_open(struct tty_struct *tty, struct file * filp)
 	port->tty = tty;
 	tty->driver_data = info;
 
-	retval = rs_startup(tty, info);
-	if (retval) {
+	scoped_guard(mutex, &port->mutex)
+		retval = rs_startup(tty, info);
+	if (retval)
 		return retval;
-	}
 
 	return tty_port_block_til_ready(port, tty, filp);
 }
-- 
2.56.1

