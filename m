Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810337;
	b=3hB0sQvgB4kVaeVCd1e7JyzXeEx0qVrun1A7CwGWTtjSRJzQhx3Y+RiFaN39ZH5Eg9Lh
	 Q8zFAeO9C4jU8qe5isa1dYp9Qw93DmNAjieq28LXznNHCQ0jDBn6+e58HItZh3naoDNwe
	 Wpgtaz5//L1P8/ueXtqD3/IUbkgeajocyjX59oFnCZPLHaYi9UCfsZ2eTqG7NKJC5NWgV
	 G9xS2bzUunOJv1I2R09a3RlC58ht1FQ2LAUTJX8CzlxdLEUUB+NHO/+VwN2gOGMcD3vtw
	 483fjifY38yPGmQ/6WZTbr1CsyO1JmKsH0s9E0X/8iIYFaI4o1zdjWYO9ZpUYE7BEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+B6k7KKF3OHLSEEy7KvBw2UYhS9JOnxSOcwa0KQ5FFc=;
	b=WXv3F4wZOz9R/6kNRuV2ZyjIYbBS26TDW544OqUIMHH5UdxC7GG3FSNf/3OcZIpufBum
	 VU5rqtgnaaPFNqJbSJlb9eM+sxz0atMZQXFm7QUplXXwGuci/0GrAIy/RxnHPcahl0AGj
	 Ncn832fzE7ej6vw1Dt8Jmhl0bMIsyA6RYstGub1mOj8Zgbz++RzQ85OBUSvKs0FuC4xCk
	 O4ctvTP0B4fJsIAI9/S3oCgO+BucaHZOqohkaWYwUIMiKEXmJe9NnGrTJ1xNJPNP97hmd
	 zQdDj3NEofKt/HO8eu2OqNWq7KKsrQcXS0h5zmfPhNlbifofi0FgJkkIIWYEl+uBCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F2nu8/yD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20A0606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2nu8/yD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67901F0092B;
	Wed,  9 Dec 2026 09:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810336;
	bh=+B6k7KKF3OHLSEEy7KvBw2UYhS9JOnxSOcwa0KQ5FFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2nu8/yDhAkCsf4PjfAuyZ8G3vhmuoc4UsPiTBV6ZKz2vZpaf6ntOdyZX/IsKZI/M
	 DOr1pRyqz+UkXI9yVVdX/uMV9KtPoUyOyOd4n8R4/lwm4GTKdwEeDPp0dS7fw5jL0r
	 KkSTQ8e6XpP+N44SLoufGo9fhQOUbxPNVGwjF0d4JzbjN/StDt0sXZ0stHuCRu52SL
	 h7Rn69YF/JggjK6girzCfJ6Sd3hBlHPc4WIqVTkrs+2AsQKifOY/1Ft70OXNlkypDJ
	 3u+OV67p9rcx2IjQF1lp1Bs3hOy1IZzvNPfvGn7f3qciIFCbG/QIJ7NRClWq6QYHnb
	 pmDnkH42+FWEQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 07/10] tty: rename tty_lock() & co. to tty_lock_ref() & co.
Date: Wed,  9 Dec 2026 10:58:36 +0100
Message-ID: <6af83de7ce8e030b4d19111038334a84308fcaa6.1796810085.git.jirislaby@kernel.org>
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

