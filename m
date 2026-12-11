Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979830;
	b=PH7lUTJvpzjZi5/0x5qHLP/SvZQUAzapD3Ol6Yb3+vXw4sokAZsMXd9p4txNmiTgjZMe
	 HnPkh/v+rHYrUuUBB9iAsD7kVBijWMLEPf2n5Uubrx/FEkpg30ZJ0MnMXe4R9Phx32P5N
	 DA0PwsJPfWcMuVacUO82chCY25eqHsqvyhJcT1/W6yaLw0Hm5vu/g40/uu/3c26GepgbR
	 ZnMB6OQen8+38T/QdfAHYFnZ7J3rvAyjgd3+OC2SRpjmm5pR1Q4h/o+f3tM5Rul07X21r
	 ATfgS5C+0gdIKmRVGpc9STzHTUYfM2qV87N+oNA9rfctBdQwwsqc/UKTdYYANr1lJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+B6k7KKF3OHLSEEy7KvBw2UYhS9JOnxSOcwa0KQ5FFc=;
	b=qny0L0zAZ7BCbngfs1HEd1WtNLa0SL5Z+YPuKSSF0WY5I40c/WPfMKzKb3DMwC1/Dv1I
	 OxfmEzykVzUoYmXRrjXlensCfV1vIFeifncHMreTSIJTW+HtlZLui31RO/JNLS2Z6M+KN
	 bz/Dagy2JfPJPQwsD5mYw8BzFVEs1AtxmGYXD5k+3s0abH8nT1h94tfa9aYu0hesaV8qn
	 5nbWwk+83DVflQdT2pNoKCXTP6Eb2QtaHug6yEXVBclRluA2+6MX8DtGBAMvuM07G47sF
	 b8nvGsPv/ce+au0CJ8GrppmCpmdm9wNwk32c0/QV2KxWvByfecdfJZO8WsZXyVafLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OFw/qvUP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534D6606A33B
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFw/qvUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23BFF1F0092B;
	Fri, 11 Dec 2026 09:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979830;
	bh=+B6k7KKF3OHLSEEy7KvBw2UYhS9JOnxSOcwa0KQ5FFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OFw/qvUPq89O1aZ8VPdr+vMfVTUz+VXvku8lMZxdWWvQWhpj3gyUITqq44BOlLlII
	 kekZuZPD8HLUu3wz8U8Vcw0T0UUmgYVNlfb/pYQHp2ROHEy0lzwNjQblOCBDJL/EW7
	 396+LbgeuQIRSWsTCZOgvFXz9O1eMR06LmkpxQ49nwM84xuEwypf0FzX+tIAvfkDH5
	 bBzSzOCh2eb+MxJwqEVVECuUGH9D7Y7n63QJbkkyb3nSy3DCBGfN+HmxsWy5Eoy65c
	 JG2sSp2NlvFKRGoFZKRqjqRr4qTo9aHvWW+5VOsAKBBbV9VLYLe3N+lAV1SNMgV81C
	 y6T47OyqQG74w==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v3 08/11] tty: rename tty_lock() & co. to tty_lock_ref() & co.
Date: Fri, 11 Dec 2026 10:03:28 +0100
Message-ID: <9e43fc279241a0cdd9660d7cdbd55f5312444426.1796975541.git.jirislaby@kernel.org>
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

tty_lock() takes tty::legacy_mutex and also takes a reference to the
tty (tty_kref_get()). tty_unlock() drops both. The reference keeps the
tty alive while it is locked even when the caller holds no other
reference. Only a few users need that, as described in the next patches.

To make the reference handling explicit, rename:
  tty_lock()               -> tty_lock_ref()
  tty_lock_interruptible() -> tty_lock_interruptible_ref()
  tty_unlock()             -> tty_unlock_ref()

The next patch introduces tty_lock() & co. without the reference.

This is a mechanical rename, no functional change intended.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/pty.c         |  4 ++--
 drivers/tty/tty_io.c      | 40 +++++++++++++++++++--------------------
 drivers/tty/tty_jobctrl.c |  8 ++++----
 drivers/tty/tty_ldisc.c   |  4 ++--
 drivers/tty/tty_mutex.c   | 14 +++++++-------
 drivers/tty/tty_port.c    |  4 ++--
 include/linux/tty.h       |  6 +++---
 7 files changed, 40 insertions(+), 40 deletions(-)

diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
index 9a37008c4e91..895dac5a6029 100644
--- a/drivers/tty/pty.c
+++ b/drivers/tty/pty.c
@@ -823,10 +823,10 @@ static int ptmx_open(struct inode *inode, struct file *filp)
 
 	tty_debug_hangup(tty, "opening (count=%d)\n", tty->count);
 
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	return 0;
 err_release:
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	// This will also put-ref the fsi
 	tty_release(inode, filp);
 	return retval;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 95f890f99ad8..bc9ebf4c7d41 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -578,10 +578,10 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 
 	f = tty_release_redirect(tty);
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 
 	if (test_bit(TTY_HUPPED, &tty->flags)) {
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 		return;
 	}
 
@@ -651,7 +651,7 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 	 */
 	set_bit(TTY_HUPPED, &tty->flags);
 	clear_bit(TTY_HUPPING, &tty->flags);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 
 	if (f)
 		fput(f);
@@ -1378,7 +1378,7 @@ struct tty_struct *tty_init_dev(struct tty_driver *driver, int idx)
 		goto err_module_put;
 	}
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	retval = tty_driver_install_tty(driver, tty);
 	if (retval < 0)
 		goto err_free_tty;
@@ -1411,7 +1411,7 @@ struct tty_struct *tty_init_dev(struct tty_driver *driver, int idx)
 	return tty;
 
 err_free_tty:
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	free_tty_struct(tty);
 err_module_put:
 	module_put(driver->owner);
@@ -1423,7 +1423,7 @@ struct tty_struct *tty_init_dev(struct tty_driver *driver, int idx)
 	tty_info_ratelimited(tty, "ldisc open failed (%d), clearing slot %d\n",
 			     retval, idx);
 err_release_lock:
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	release_tty(tty, idx);
 	return ERR_PTR(retval);
 }
@@ -1669,7 +1669,7 @@ int tty_kopen_finish(struct tty_struct *tty)
 		clear_bit(TTY_HUPPED, &tty->flags);
 	}
 
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 
 	return ret;
 }
@@ -1688,10 +1688,10 @@ EXPORT_SYMBOL_GPL(tty_kopen_finish);
  */
 void tty_close(struct tty_struct *tty)
 {
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	if (tty->ops->close)
 		tty->ops->close(tty, NULL);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 }
 EXPORT_SYMBOL_GPL(tty_close);
 
@@ -1754,7 +1754,7 @@ int tty_release(struct inode *inode, struct file *filp)
 	if (tty_paranoia_check(tty, inode, __func__))
 		return 0;
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	check_tty_count(tty, __func__);
 
 	__tty_fasync(-1, filp, 0);
@@ -1765,7 +1765,7 @@ int tty_release(struct inode *inode, struct file *filp)
 		o_tty = tty->link;
 
 	if (tty_release_checks(tty, idx)) {
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 		return 0;
 	}
 
@@ -1868,7 +1868,7 @@ int tty_release(struct inode *inode, struct file *filp)
 	final = !tty->count && !(o_tty && o_tty->count);
 
 	tty_unlock_slave(o_tty);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 
 	/* At this point, the tty->count == 0 should ensure a dead tty
 	 * cannot be re-opened by a racing opener.
@@ -1908,12 +1908,12 @@ static struct tty_struct *tty_open_current_tty(dev_t device, struct file *filp)
 
 	filp->f_flags |= O_NONBLOCK; /* Don't let /dev/tty block */
 	/* noctty = 1; */
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	tty_kref_put(tty);	/* safe to drop the kref now */
 
 	retval = tty_reopen(tty);
 	if (retval < 0) {
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 		tty = ERR_PTR(retval);
 	}
 	return tty;
@@ -2086,7 +2086,7 @@ static struct tty_struct *tty_open_by_driver(dev_t device,
 			goto out;
 		}
 		mutex_unlock(&tty_mutex);
-		retval = tty_lock_interruptible(tty);
+		retval = tty_lock_interruptible_ref(tty);
 		tty_kref_put(tty);  /* drop kref from tty_driver_lookup_tty() */
 		if (retval) {
 			if (retval == -EINTR)
@@ -2096,7 +2096,7 @@ static struct tty_struct *tty_open_by_driver(dev_t device,
 		}
 		retval = tty_reopen(tty);
 		if (retval < 0) {
-			tty_unlock(tty);
+			tty_unlock_ref(tty);
 			tty = ERR_PTR(retval);
 		}
 	} else { /* Returns with the tty_lock held for now */
@@ -2172,7 +2172,7 @@ static int tty_open(struct inode *inode, struct file *filp)
 	if (retval) {
 		tty_debug_hangup(tty, "open error %d, releasing\n", retval);
 
-		tty_unlock(tty); /* need to call tty_release without BTM */
+		tty_unlock_ref(tty); /* need to call tty_release without BTM */
 		tty_release(inode, filp);
 		if (retval != -ERESTARTSYS)
 			return retval;
@@ -2197,7 +2197,7 @@ static int tty_open(struct inode *inode, struct file *filp)
 		  tty->driver->subtype == PTY_TYPE_MASTER);
 	if (!noctty)
 		tty_open_proc_set_tty(filp, tty);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	return 0;
 }
 
@@ -2277,10 +2277,10 @@ static int tty_fasync(int fd, struct file *filp, int on)
 	struct tty_struct *tty = file_tty(filp);
 	int retval = -ENOTTY;
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	if (!tty_hung_up_p(filp))
 		retval = __tty_fasync(fd, filp, on);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 
 	return retval;
 }
diff --git a/drivers/tty/tty_jobctrl.c b/drivers/tty/tty_jobctrl.c
index 37929fb56174..a4698a02bde4 100644
--- a/drivers/tty/tty_jobctrl.c
+++ b/drivers/tty/tty_jobctrl.c
@@ -304,14 +304,14 @@ void disassociate_ctty(int on_exit)
 	if (tty) {
 		unsigned long flags;
 
-		tty_lock(tty);
+		tty_lock_ref(tty);
 		spin_lock_irqsave(&tty->ctrl.lock, flags);
 		put_pid(tty->ctrl.session);
 		put_pid(tty->ctrl.pgrp);
 		tty->ctrl.session = NULL;
 		tty->ctrl.pgrp = NULL;
 		spin_unlock_irqrestore(&tty->ctrl.lock, flags);
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 		tty_kref_put(tty);
 	}
 
@@ -366,7 +366,7 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 {
 	int ret = 0;
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	read_lock(&tasklist_lock);
 
 	if (current->signal->leader &&
@@ -407,7 +407,7 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 	proc_set_tty(tty);
 unlock:
 	read_unlock(&tasklist_lock);
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	return ret;
 }
 
diff --git a/drivers/tty/tty_ldisc.c b/drivers/tty/tty_ldisc.c
index 27fe8236f662..23bb923734b1 100644
--- a/drivers/tty/tty_ldisc.c
+++ b/drivers/tty/tty_ldisc.c
@@ -525,7 +525,7 @@ int tty_set_ldisc(struct tty_struct *tty, int disc)
 	if (IS_ERR(new_ldisc))
 		return PTR_ERR(new_ldisc);
 
-	tty_lock(tty);
+	tty_lock_ref(tty);
 	retval = tty_ldisc_lock(tty, 5 * HZ);
 	if (retval)
 		goto err;
@@ -591,7 +591,7 @@ int tty_set_ldisc(struct tty_struct *tty, int disc)
 	tty_buffer_restart_work(tty->port);
 err:
 	tty_ldisc_put(new_ldisc);	/* drop the extra reference */
-	tty_unlock(tty);
+	tty_unlock_ref(tty);
 	return retval;
 }
 EXPORT_SYMBOL_GPL(tty_set_ldisc);
diff --git a/drivers/tty/tty_mutex.c b/drivers/tty/tty_mutex.c
index cf28c0ea3be7..1379fa7565a1 100644
--- a/drivers/tty/tty_mutex.c
+++ b/drivers/tty/tty_mutex.c
@@ -9,14 +9,14 @@
  * Getting the big tty mutex.
  */
 
-void tty_lock(struct tty_struct *tty)
+void tty_lock_ref(struct tty_struct *tty)
 {
 	tty_kref_get(tty);
 	mutex_lock(&tty->legacy_mutex);
 }
-EXPORT_SYMBOL(tty_lock);
+EXPORT_SYMBOL(tty_lock_ref);
 
-int tty_lock_interruptible(struct tty_struct *tty)
+int tty_lock_interruptible_ref(struct tty_struct *tty)
 {
 	int ret;
 
@@ -27,23 +27,23 @@ int tty_lock_interruptible(struct tty_struct *tty)
 	return ret;
 }
 
-void tty_unlock(struct tty_struct *tty)
+void tty_unlock_ref(struct tty_struct *tty)
 {
 	mutex_unlock(&tty->legacy_mutex);
 	tty_kref_put(tty);
 }
-EXPORT_SYMBOL(tty_unlock);
+EXPORT_SYMBOL(tty_unlock_ref);
 
 void tty_lock_slave(struct tty_struct *tty)
 {
 	if (tty && tty != tty->link)
-		tty_lock(tty);
+		tty_lock_ref(tty);
 }
 
 void tty_unlock_slave(struct tty_struct *tty)
 {
 	if (tty && tty != tty->link)
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 }
 
 void tty_set_lock_subclass(struct tty_struct *tty)
diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 4ca4796d1309..659a41de7f22 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -591,9 +591,9 @@ int tty_port_block_til_ready(struct tty_port *port,
 			retval = -ERESTARTSYS;
 			break;
 		}
-		tty_unlock(tty);
+		tty_unlock_ref(tty);
 		schedule();
-		tty_lock(tty);
+		tty_lock_ref(tty);
 	}
 	finish_wait(&port->open_wait, &wait);
 
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 87d43ad695fe..43e5a76aaa3c 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -509,9 +509,9 @@ long vt_compat_ioctl(struct tty_struct *tty, unsigned int cmd,
 
 /* tty_mutex.c */
 /* functions for preparation of BKL removal */
-void tty_lock(struct tty_struct *tty);
-int  tty_lock_interruptible(struct tty_struct *tty);
-void tty_unlock(struct tty_struct *tty);
+void tty_lock_ref(struct tty_struct *tty);
+int  tty_lock_interruptible_ref(struct tty_struct *tty);
+void tty_unlock_ref(struct tty_struct *tty);
 void tty_lock_slave(struct tty_struct *tty);
 void tty_unlock_slave(struct tty_struct *tty);
 void tty_set_lock_subclass(struct tty_struct *tty);
-- 
2.56.1

