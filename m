Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409654;
	b=5ciP51iwELMKtHiyNVPnIspoVhhH6yr39H7a6RP5pSlBOv8t1aFdkyJiAM91lcDebKCM
	 cGM7PXlLSnwTFtZcCjgcsR4HUJ3lQT3laliGRmkG2/q1xDh6LQMua1mSXMvRV0+aQfLum
	 TM/BA1FVggnJagOp0qS0p0hG3j2xrTH2dMStymft3hswUkaEjdD6ZmyizmVb+M507ajCM
	 jvH1TfRZTD/ObECReuEX1oU+1y/u3jLzZfSps6hJXIW0SSuby1cuEGpSCasXWaqhQUaXT
	 3qnIU6zJO7OmH7NVhi5hQMhwq3gh3x0hO8O7BoetrF62qu85aNhKDMMtWZ0Z7pSh8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Olr5czdtqnRtJyZy7JHxw8CICn08R8DS9bYcHJGVGYk=;
	b=fh+4WmRL6mGr/3YNKEzCWGazuaAqvswLrJTBrC12xY4DFfVR+LtmVQECpuRGNwEpI2Bv
	 FQ7xs01n8DjD+6PPv4RD417/0A4eHCnV4Z3xF1ZYuXL2iyKdmKkFmcwCaMM8XRhHfL+T9
	 Rsk/OOghkHzZgDvM7BN5Pn96SOmb0S3/bYySXEH6iUK3B1fkRTOJEeQa9QlzidJc9W3xl
	 WW1YwpyppnefvC7lDRCiypO14XEkgCP/4dKWil/9UNnJ/gnuGurjtl1YT/kjRQWDX6Ye7
	 yPvULUr22e329pghRJ6qV4Ap0nLvOFP/CwFBkhncXRJahTbDT787x83UpXf5EcJl4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVzAPOO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5791C606A690
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVzAPOO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309141F0156C;
	Wed, 16 Dec 2026 08:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409654;
	bh=Olr5czdtqnRtJyZy7JHxw8CICn08R8DS9bYcHJGVGYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GVzAPOO+kV4wNyYr5E0EoRcmOq9LirzAqYvXZS0hqv2r63mE5YWJYYjWMLZUECCFI
	 DKv0EBgS4S6gA7mVCfth9Z9vCzeMf8fNWXNS7qwNE9aFK+c+l56yhei/+66tlpqeLW
	 J3CZ2tXn0l/LMelwV5MQLwP+DZJjXvF3A/9ArVcE4j7veg2O4c43XFNB3mMYDKEKj6
	 OqUr/kE+kROLRYjmrqACofM5GkJjWJVqzPCNk7J8QWXyWE2x4rMFoSkZjmJ3uV2Crr
	 7bldg6JYbAynkvV1cbFRiFRALDIiw95gGu2jnOmfBGXQuauB7BKwjP98Td1LxmAl5U
	 awj18EDg3fI1g==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 06/19] tty: hvc: use guard()s
Date: Wed, 16 Dec 2026 09:27:08 +0100
Message-ID: <caa234558531297b5fcae5106bac13a68f577505.1797409533.git.jirislaby@kernel.org>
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

Use guard()s and scoped_guard()s for hvc_structs_mutex, hp->lock,
hp->port.lock and console_lock. Use the tty_port_tty guard in
hvc_set_winsz() to hold the tty reference.

This simplifies the code by dropping the explicit unlocks, the flags
variables and the duplicated unlock paths in hvc_open(),
hvc_get_by_index(), hvc_close() and hvc_hangup(). In hvc_open(), the
result of the fast-path check is stored in first_open, so hvc_kick() is
still called without the port lock held. In hvc_close(), the final-close
path leaves the locked scope via break, so everything that can sleep
still runs without the port lock held.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
Cc: linuxppc-dev@lists.ozlabs.org
---
 drivers/tty/hvc/hvc_console.c | 186 +++++++++++++++-------------------
 1 file changed, 79 insertions(+), 107 deletions(-)

diff --git a/drivers/tty/hvc/hvc_console.c b/drivers/tty/hvc/hvc_console.c
index 45d090bf090e..0dd108d6e74b 100644
--- a/drivers/tty/hvc/hvc_console.c
+++ b/drivers/tty/hvc/hvc_console.c
@@ -90,24 +90,18 @@ static int last_hvc = -1;
 static struct hvc_struct *hvc_get_by_index(int index)
 {
 	struct hvc_struct *hp;
-	unsigned long flags;
 
-	mutex_lock(&hvc_structs_mutex);
+	guard(mutex)(&hvc_structs_mutex);
 
 	list_for_each_entry(hp, &hvc_structs, next) {
-		spin_lock_irqsave(&hp->lock, flags);
+		guard(spinlock_irqsave)(&hp->lock);
 		if (hp->index == index) {
 			tty_port_get(&hp->port);
-			spin_unlock_irqrestore(&hp->lock, flags);
-			mutex_unlock(&hvc_structs_mutex);
 			return hp;
 		}
-		spin_unlock_irqrestore(&hp->lock, flags);
 	}
-	hp = NULL;
-	mutex_unlock(&hvc_structs_mutex);
 
-	return hp;
+	return NULL;
 }
 
 static int __hvc_flush(const struct hv_ops *ops, uint32_t vtermno, bool wait)
@@ -249,15 +243,10 @@ console_initcall(hvc_console_init);
 static void hvc_port_destruct(struct tty_port *port)
 {
 	struct hvc_struct *hp = container_of(port, struct hvc_struct, port);
-	unsigned long flags;
 
-	mutex_lock(&hvc_structs_mutex);
-
-	spin_lock_irqsave(&hp->lock, flags);
-	list_del(&(hp->next));
-	spin_unlock_irqrestore(&hp->lock, flags);
-
-	mutex_unlock(&hvc_structs_mutex);
+	scoped_guard(mutex, &hvc_structs_mutex)
+		scoped_guard(spinlock_irqsave, &hp->lock)
+			list_del(&hp->next);
 
 	kfree(hp);
 }
@@ -347,17 +336,17 @@ static int hvc_install(struct tty_driver *driver, struct tty_struct *tty)
 static int hvc_open(struct tty_struct *tty, struct file * filp)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
+	bool first_open;
 	int rc = 0;
 
-	spin_lock_irqsave(&hp->port.lock, flags);
 	/* Check and then increment for fast path open. */
-	if (hp->port.count++ > 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock)
+		first_open = hp->port.count++ == 0;
+
+	if (!first_open) {
 		hvc_kick();
 		return 0;
-	} /* else count == 0 */
-	spin_unlock_irqrestore(&hp->port.lock, flags);
+	}
 
 	tty_port_tty_set(&hp->port, tty);
 
@@ -389,44 +378,43 @@ static int hvc_open(struct tty_struct *tty, struct file * filp)
 static void hvc_close(struct tty_struct *tty, struct file * filp)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
 
 	if (tty_hung_up_p(filp))
 		return;
 
-	spin_lock_irqsave(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock) {
+		if (--hp->port.count == 0)
+			break;
 
-	if (--hp->port.count == 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-		/* We are done with the tty pointer now. */
-		tty_port_tty_set(&hp->port, NULL);
+		if (hp->port.count < 0)
+			printk(KERN_ERR "hvc_close %X: oops, count is %d\n",
+			       hp->vtermno, hp->port.count);
+		return;
+	}
 
-		if (!tty_port_initialized(&hp->port))
-			return;
+	/* We are done with the tty pointer now. */
+	tty_port_tty_set(&hp->port, NULL);
 
-		if (C_HUPCL(tty))
-			if (hp->ops->dtr_rts)
-				hp->ops->dtr_rts(hp, false);
+	if (!tty_port_initialized(&hp->port))
+		return;
 
-		if (hp->ops->notifier_del)
-			hp->ops->notifier_del(hp, hp->data);
+	if (C_HUPCL(tty))
+		if (hp->ops->dtr_rts)
+			hp->ops->dtr_rts(hp, false);
 
-		/* cancel pending tty resize work */
-		cancel_work_sync(&hp->tty_resize);
+	if (hp->ops->notifier_del)
+		hp->ops->notifier_del(hp, hp->data);
 
-		/*
-		 * Chain calls chars_in_buffer() and returns immediately if
-		 * there is no buffered data otherwise sleeps on a wait queue
-		 * waking periodically to check chars_in_buffer().
-		 */
-		tty_wait_until_sent(tty, HVC_CLOSE_WAIT);
-		tty_port_set_initialized(&hp->port, false);
-	} else {
-		if (hp->port.count < 0)
-			printk(KERN_ERR "hvc_close %X: oops, count is %d\n",
-				hp->vtermno, hp->port.count);
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-	}
+	/* cancel pending tty resize work */
+	cancel_work_sync(&hp->tty_resize);
+
+	/*
+	 * Chain calls chars_in_buffer() and returns immediately if
+	 * there is no buffered data otherwise sleeps on a wait queue
+	 * waking periodically to check chars_in_buffer().
+	 */
+	tty_wait_until_sent(tty, HVC_CLOSE_WAIT);
+	tty_port_set_initialized(&hp->port, false);
 }
 
 static void hvc_cleanup(struct tty_struct *tty)
@@ -439,7 +427,6 @@ static void hvc_cleanup(struct tty_struct *tty)
 static void hvc_hangup(struct tty_struct *tty)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
 
 	if (!hp)
 		return;
@@ -447,20 +434,18 @@ static void hvc_hangup(struct tty_struct *tty)
 	/* cancel pending tty resize work */
 	cancel_work_sync(&hp->tty_resize);
 
-	spin_lock_irqsave(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock) {
+		/*
+		 * The N_TTY line discipline has problems such that in a close vs
+		 * open->hangup case this can be called after the final close so prevent
+		 * that from happening for now.
+		 */
+		if (hp->port.count <= 0)
+			return;
 
-	/*
-	 * The N_TTY line discipline has problems such that in a close vs
-	 * open->hangup case this can be called after the final close so prevent
-	 * that from happening for now.
-	 */
-	if (hp->port.count <= 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-		return;
+		hp->port.count = 0;
 	}
 
-	hp->port.count = 0;
-	spin_unlock_irqrestore(&hp->port.lock, flags);
 	tty_port_tty_set(&hp->port, NULL);
 
 	hp->n_outbuf = 0;
@@ -499,8 +484,7 @@ static int hvc_push(struct hvc_struct *hp)
 static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
-	size_t rsize, written = 0;
+	size_t written = 0;
 
 	/* This write was probably executed during a tty close. */
 	if (!hp)
@@ -513,25 +497,23 @@ static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
 	while (count > 0) {
 		int ret = 0;
 
-		spin_lock_irqsave(&hp->lock, flags);
-
-		rsize = hp->outbuf_size - hp->n_outbuf;
+		scoped_guard(spinlock_irqsave, &hp->lock) {
+			size_t rsize = hp->outbuf_size - hp->n_outbuf;
+
+			if (rsize) {
+				if (rsize > count)
+					rsize = count;
+				memcpy(hp->outbuf + hp->n_outbuf, buf, rsize);
+				count -= rsize;
+				buf += rsize;
+				hp->n_outbuf += rsize;
+				written += rsize;
+			}
 
-		if (rsize) {
-			if (rsize > count)
-				rsize = count;
-			memcpy(hp->outbuf + hp->n_outbuf, buf, rsize);
-			count -= rsize;
-			buf += rsize;
-			hp->n_outbuf += rsize;
-			written += rsize;
+			if (hp->n_outbuf > 0)
+				ret = hvc_push(hp);
 		}
 
-		if (hp->n_outbuf > 0)
-			ret = hvc_push(hp);
-
-		spin_unlock_irqrestore(&hp->lock, flags);
-
 		if (!ret)
 			break;
 
@@ -562,23 +544,17 @@ static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
  */
 static void hvc_set_winsz(struct work_struct *work)
 {
-	struct hvc_struct *hp;
-	unsigned long hvc_flags;
-	struct tty_struct *tty;
+	struct hvc_struct *hp = container_of(work, struct hvc_struct, tty_resize);
 	struct winsize ws;
 
-	hp = container_of(work, struct hvc_struct, tty_resize);
+	scoped_guard(tty_port_tty, &hp->port) {
+		struct tty_struct *tty = scoped_tty();
 
-	tty = tty_port_tty_get(&hp->port);
-	if (!tty)
-		return;
+		scoped_guard(spinlock_irqsave, &hp->lock)
+			ws = hp->ws;
 
-	spin_lock_irqsave(&hp->lock, hvc_flags);
-	ws = hp->ws;
-	spin_unlock_irqrestore(&hp->lock, hvc_flags);
-
-	tty_do_resize(tty, &ws);
-	tty_kref_put(tty);
+		tty_do_resize(tty, &ws);
+	}
 }
 
 /*
@@ -799,12 +775,11 @@ static int khvcd(void *unused)
 		try_to_freeze();
 		wmb();
 		if (!cpus_are_in_xmon()) {
-			mutex_lock(&hvc_structs_mutex);
+			guard(mutex)(&hvc_structs_mutex);
 			list_for_each_entry(hp, &hvc_structs, next) {
 				poll_mask |= __hvc_poll(hp, true);
 				cond_resched();
 			}
-			mutex_unlock(&hvc_structs_mutex);
 		} else
 			poll_mask |= HVC_POLL_READ;
 		if (hvc_kicked)
@@ -976,22 +951,19 @@ EXPORT_SYMBOL_GPL(hvc_alloc);
 
 void hvc_remove(struct hvc_struct *hp)
 {
-	unsigned long flags;
 	struct tty_struct *tty;
 
 	tty = tty_port_tty_get(&hp->port);
 
-	console_lock();
-	spin_lock_irqsave(&hp->lock, flags);
-	if (hp->index < MAX_NR_HVC_CONSOLES) {
-		vtermnos[hp->index] = -1;
-		cons_ops[hp->index] = NULL;
-	}
-
-	/* Don't whack hp->irq because tty_hangup() will need to free the irq. */
+	scoped_guard(console_lock)
+		scoped_guard(spinlock_irqsave, &hp->lock) {
+			if (hp->index < MAX_NR_HVC_CONSOLES) {
+				vtermnos[hp->index] = -1;
+				cons_ops[hp->index] = NULL;
+			}
 
-	spin_unlock_irqrestore(&hp->lock, flags);
-	console_unlock();
+			/* Don't whack hp->irq because tty_hangup() will need to free the irq. */
+		}
 
 	/*
 	 * We 'put' the instance that was grabbed when the kref instance
-- 
2.56.1

