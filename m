Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409660;
	b=HEBo3TYY99rp/6iWaraj5mnh0kbfUxCGY8knVpVaozCHM3fLeeq+taxJK8rzSFK1/t++
	 cBuh2PmXwAt0VkDU7qPXFhZCnp8YyFtNSyrwYYFfbKp9dWwKyEqmDiSGZrzg56njcFUa/
	 ZmGaWrmfGNSfSQjxly+QmiaOHnXVqzB2583xbeeAcA5KjM9VJG3erQK0sOxeTI181/UGf
	 AS984BWaXEP6aQEBpyUeCcT4CZdKI639mF5TLqEbICiS7McE2tZXec2YQgB1Gu2mAhZN+
	 gW26P+cq6Ne/HNMUiluJZmNfKRNXZjAR6ojMulHGjutn8zrnuw9LUAc51zoA247cgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nAWINYYvh3YrisL/q48rBk/r+PzJwNTvV0ip253QKnM=;
	b=tyRTtoKdTZMEDN20naS/kfTjdE8xy6mEN6ErdQupMTa14FlZiAHd6KjDuf8d1YFxZ7cJ
	 ROc1tLvesfdYrTkhuCgrMwTyVGKIxT9fYf57SuhTxT4HTLmifnpQbZF32GW21ms78UPgr
	 7POsyJvFXNhqSDhNKIyV1cKd3ge6/9icueL7KAcUGBJM0nVcCX4NV062NZprsa/REPbt/
	 vyvwKGPIxG94+Yq3fNGar2zBBcV1Y3gp2vi1QlU8rXDf5Ti+5yZggDK1OwAV5+sHOjwU9
	 6VI6IsedMMtEUi/roId+DF1VHHFJReoeSlbLE/6YbXzU4N8W67WIk0gFHga1dfRGmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/k6Z6oi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5C3606A322
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/k6Z6oi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29761F00936;
	Wed, 16 Dec 2026 08:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409660;
	bh=nAWINYYvh3YrisL/q48rBk/r+PzJwNTvV0ip253QKnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y/k6Z6oie7n2N31zvdx2Z4i2k3UGX8NQ+iyI5zuSdxRQWJXKDXMc/fbhWQivS9vbe
	 sLT9SV/8ilCxKB4QvdrDQAvj4NdO4zN0aLheIN3IXEvXLNU24aGjvjDlbLr3Jw4OnN
	 Q6tbf3ANTtTWjyts+vm6JNsFqAUrlJ65nXtazyhSDfKx8MnFljJKEAA9GVzUC5JmBi
	 9hqyv+sEFSMT4Ot5tNL6MybB6Zeb/GniVPYeVLu8gG5javueKyFeG2+i/QpZ7ApUNP
	 6ogFAmEbxk4LWiwwwrl2kLTjZo9OjHPON/RM5xd0jOSojorte8ULIwbYITj/jxDQzW
	 3puFX62493OeA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 11/19] tty: tty_jobctrl: use guard()s
Date: Wed, 16 Dec 2026 09:27:13 +0100
Message-ID: <3f38727e2197f4d60790a9d76fa12eb27161ff35.1797409533.git.jirislaby@kernel.org>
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

Convert the explicit lock/unlock pairs of tty->ctrl.lock,
sighand->siglock, tasklist_lock, RCU and tty_lock() to guard() and
scoped_guard(). Use the new tty_current class for the
get_current_tty()/tty_kref_put() pairs in disassociate_ctty().

This drops the flags and ret variables and the unlock label in
tiocsctty(), and lets __tty_check_change() and the getters return
directly.

The lock scopes and the nesting order are unchanged. Where a guard now
extends to the end of a function, the lock was already released as the
last operation there.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_jobctrl.c | 183 ++++++++++++++++----------------------
 1 file changed, 77 insertions(+), 106 deletions(-)

diff --git a/drivers/tty/tty_jobctrl.c b/drivers/tty/tty_jobctrl.c
index 37929fb56174..a2f423723f5b 100644
--- a/drivers/tty/tty_jobctrl.c
+++ b/drivers/tty/tty_jobctrl.c
@@ -32,38 +32,39 @@ static int is_ignored(int sig)
  */
 int __tty_check_change(struct tty_struct *tty, int sig)
 {
-	unsigned long flags;
 	struct pid *pgrp, *tty_pgrp;
-	int ret = 0;
 
 	if (current->signal->tty != tty)
 		return 0;
 
-	rcu_read_lock();
-	pgrp = task_pgrp(current);
+	scoped_guard(rcu) {
+		pgrp = task_pgrp(current);
 
-	spin_lock_irqsave(&tty->ctrl.lock, flags);
-	tty_pgrp = tty->ctrl.pgrp;
-	spin_unlock_irqrestore(&tty->ctrl.lock, flags);
+		scoped_guard(spinlock_irqsave, &tty->ctrl.lock)
+			tty_pgrp = tty->ctrl.pgrp;
+
+		if (!tty_pgrp || pgrp == tty_pgrp)
+			break;
 
-	if (tty_pgrp && pgrp != tty_pgrp) {
 		if (is_ignored(sig)) {
 			if (sig == SIGTTIN)
-				ret = -EIO;
-		} else if (is_current_pgrp_orphaned())
-			ret = -EIO;
-		else {
-			kill_pgrp(pgrp, sig, 1);
-			set_thread_flag(TIF_SIGPENDING);
-			ret = -ERESTARTSYS;
+				return -EIO;
+			return 0;
 		}
+
+		if (is_current_pgrp_orphaned())
+			return -EIO;
+
+		kill_pgrp(pgrp, sig, 1);
+		set_thread_flag(TIF_SIGPENDING);
+
+		return -ERESTARTSYS;
 	}
-	rcu_read_unlock();
 
 	if (!tty_pgrp)
 		tty_warn(tty, "sig=%d, tty->pgrp == NULL!\n", sig);
 
-	return ret;
+	return 0;
 }
 
 int tty_check_change(struct tty_struct *tty)
@@ -74,13 +75,12 @@ EXPORT_SYMBOL(tty_check_change);
 
 void proc_clear_tty(struct task_struct *p)
 {
-	unsigned long flags;
 	struct tty_struct *tty;
 
-	spin_lock_irqsave(&p->sighand->siglock, flags);
-	tty = p->signal->tty;
-	p->signal->tty = NULL;
-	spin_unlock_irqrestore(&p->sighand->siglock, flags);
+	scoped_guard(spinlock_irqsave, &p->sighand->siglock) {
+		tty = p->signal->tty;
+		p->signal->tty = NULL;
+	}
 	tty_kref_put(tty);
 }
 
@@ -97,18 +97,17 @@ void proc_clear_tty(struct task_struct *p)
  */
 static void __proc_set_tty(struct tty_struct *tty)
 {
-	unsigned long flags;
+	scoped_guard(spinlock_irqsave, &tty->ctrl.lock) {
+		/*
+		 * The session and fg pgrp references will be non-NULL if
+		 * tiocsctty() is stealing the controlling tty
+		 */
+		put_pid(tty->ctrl.session);
+		put_pid(tty->ctrl.pgrp);
+		tty->ctrl.pgrp = get_pid(task_pgrp(current));
+		tty->ctrl.session = get_pid(task_session(current));
+	}
 
-	spin_lock_irqsave(&tty->ctrl.lock, flags);
-	/*
-	 * The session and fg pgrp references will be non-NULL if
-	 * tiocsctty() is stealing the controlling tty
-	 */
-	put_pid(tty->ctrl.session);
-	put_pid(tty->ctrl.pgrp);
-	tty->ctrl.pgrp = get_pid(task_pgrp(current));
-	tty->ctrl.session = get_pid(task_session(current));
-	spin_unlock_irqrestore(&tty->ctrl.lock, flags);
 	if (current->signal->tty) {
 		tty_debug(tty, "current tty %s not NULL!!\n",
 			  current->signal->tty->name);
@@ -121,9 +120,8 @@ static void __proc_set_tty(struct tty_struct *tty)
 
 static void proc_set_tty(struct tty_struct *tty)
 {
-	spin_lock_irq(&current->sighand->siglock);
+	guard(spinlock_irq)(&current->sighand->siglock);
 	__proc_set_tty(tty);
-	spin_unlock_irq(&current->sighand->siglock);
 }
 
 /*
@@ -131,8 +129,9 @@ static void proc_set_tty(struct tty_struct *tty)
  */
 void tty_open_proc_set_tty(struct file *filp, struct tty_struct *tty)
 {
-	read_lock(&tasklist_lock);
-	spin_lock_irq(&current->sighand->siglock);
+	guard(read_lock)(&tasklist_lock);
+	guard(spinlock_irq)(&current->sighand->siglock);
+
 	if (current->signal->leader &&
 	    !current->signal->tty &&
 	    tty->ctrl.session == NULL) {
@@ -153,19 +152,12 @@ void tty_open_proc_set_tty(struct file *filp, struct tty_struct *tty)
 		if (filp->f_mode & FMODE_READ)
 			__proc_set_tty(tty);
 	}
-	spin_unlock_irq(&current->sighand->siglock);
-	read_unlock(&tasklist_lock);
 }
 
 struct tty_struct *get_current_tty(void)
 {
-	struct tty_struct *tty;
-	unsigned long flags;
-
-	spin_lock_irqsave(&current->sighand->siglock, flags);
-	tty = tty_kref_get(current->signal->tty);
-	spin_unlock_irqrestore(&current->sighand->siglock, flags);
-	return tty;
+	guard(spinlock_irqsave)(&current->sighand->siglock);
+	return tty_kref_get(current->signal->tty);
 }
 EXPORT_SYMBOL_GPL(get_current_tty);
 
@@ -202,7 +194,8 @@ int tty_signal_session_leader(struct tty_struct *tty, int exit_session)
 	read_lock(&tasklist_lock);
 	if (tty->ctrl.session) {
 		do_each_pid_task(tty->ctrl.session, PIDTYPE_SID, p) {
-			spin_lock_irq(&p->sighand->siglock);
+			guard(spinlock_irq)(&p->sighand->siglock);
+
 			if (p->signal->tty == tty) {
 				p->signal->tty = NULL;
 				/*
@@ -211,20 +204,18 @@ int tty_signal_session_leader(struct tty_struct *tty, int exit_session)
 				 */
 				refs++;
 			}
-			if (!p->signal->leader) {
-				spin_unlock_irq(&p->sighand->siglock);
+			if (!p->signal->leader)
 				continue;
-			}
 			send_signal_locked(SIGHUP, SEND_SIG_PRIV, p, PIDTYPE_TGID);
 			send_signal_locked(SIGCONT, SEND_SIG_PRIV, p, PIDTYPE_TGID);
 			put_pid(p->signal->tty_old_pgrp);  /* A noop */
-			spin_lock(&tty->ctrl.lock);
+
+			guard(spinlock)(&tty->ctrl.lock);
+
 			tty_pgrp = get_pid(tty->ctrl.pgrp);
 			if (tty->ctrl.pgrp)
 				p->signal->tty_old_pgrp =
 					get_pid(tty->ctrl.pgrp);
-			spin_unlock(&tty->ctrl.lock);
-			spin_unlock_irq(&p->sighand->siglock);
 		} while_each_pid_task(tty->ctrl.session, PIDTYPE_SID, p);
 	}
 	read_unlock(&tasklist_lock);
@@ -264,13 +255,13 @@ int tty_signal_session_leader(struct tty_struct *tty, int exit_session)
  */
 void disassociate_ctty(int on_exit)
 {
-	struct tty_struct *tty;
-
 	if (!current->signal->leader)
 		return;
 
-	tty = get_current_tty();
-	if (tty) {
+	bool has_tty = false;
+	scoped_guard(tty_current) {
+		has_tty = true;
+		struct tty_struct *tty = scoped_current_tty();
 		if (on_exit && tty->driver->type != TTY_DRIVER_TYPE_PTY) {
 			tty_vhangup_session(tty);
 		} else {
@@ -283,15 +274,16 @@ void disassociate_ctty(int on_exit)
 				put_pid(tty_pgrp);
 			}
 		}
-		tty_kref_put(tty);
+	}
 
-	} else if (on_exit) {
+	if (!has_tty && on_exit) {
 		struct pid *old_pgrp;
 
-		spin_lock_irq(&current->sighand->siglock);
-		old_pgrp = current->signal->tty_old_pgrp;
-		current->signal->tty_old_pgrp = NULL;
-		spin_unlock_irq(&current->sighand->siglock);
+		scoped_guard(spinlock_irq, &current->sighand->siglock) {
+			old_pgrp = current->signal->tty_old_pgrp;
+			current->signal->tty_old_pgrp = NULL;
+		}
+
 		if (old_pgrp) {
 			kill_pgrp(old_pgrp, SIGHUP, on_exit);
 			kill_pgrp(old_pgrp, SIGCONT, on_exit);
@@ -300,19 +292,15 @@ void disassociate_ctty(int on_exit)
 		return;
 	}
 
-	tty = get_current_tty();
-	if (tty) {
-		unsigned long flags;
+	scoped_guard(tty_current) {
+		struct tty_struct *tty = scoped_current_tty();
 
-		tty_lock(tty);
-		spin_lock_irqsave(&tty->ctrl.lock, flags);
+		guard(tty_lock)(tty);
+		guard(spinlock_irqsave)(&tty->ctrl.lock);
 		put_pid(tty->ctrl.session);
 		put_pid(tty->ctrl.pgrp);
 		tty->ctrl.session = NULL;
 		tty->ctrl.pgrp = NULL;
-		spin_unlock_irqrestore(&tty->ctrl.lock, flags);
-		tty_unlock(tty);
-		tty_kref_put(tty);
 	}
 
 	/* If tty->ctrl.pgrp is not NULL, it may be assigned to
@@ -320,15 +308,14 @@ void disassociate_ctty(int on_exit)
 	 * cause pid memleak. Release current->signal->tty_old_pgrp
 	 * after tty->ctrl.pgrp set to NULL.
 	 */
-	spin_lock_irq(&current->sighand->siglock);
-	put_pid(current->signal->tty_old_pgrp);
-	current->signal->tty_old_pgrp = NULL;
-	spin_unlock_irq(&current->sighand->siglock);
+	scoped_guard(spinlock_irq, &current->sighand->siglock) {
+		put_pid(current->signal->tty_old_pgrp);
+		current->signal->tty_old_pgrp = NULL;
+	}
 
 	/* Now clear signal->tty under the lock */
-	read_lock(&tasklist_lock);
+	guard(read_lock)(&tasklist_lock);
 	session_clear_tty(task_session(current));
-	read_unlock(&tasklist_lock);
 }
 
 /*
@@ -364,23 +351,18 @@ void no_tty(void)
  */
 static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 {
-	int ret = 0;
+	guard(tty_lock)(tty);
+	guard(read_lock)(&tasklist_lock);
 
-	tty_lock(tty);
-	read_lock(&tasklist_lock);
-
-	if (current->signal->leader &&
-			task_session(current) == tty->ctrl.session)
-		goto unlock;
+	if (current->signal->leader && task_session(current) == tty->ctrl.session)
+		return 0;
 
 	/*
 	 * The process must be a session leader and
 	 * not have a controlling tty already.
 	 */
-	if (!current->signal->leader || current->signal->tty) {
-		ret = -EPERM;
-		goto unlock;
-	}
+	if (!current->signal->leader || current->signal->tty)
+		return -EPERM;
 
 	if (tty->ctrl.session) {
 		/*
@@ -393,22 +375,17 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 			 */
 			session_clear_tty(tty->ctrl.session);
 		} else {
-			ret = -EPERM;
-			goto unlock;
+			return -EPERM;
 		}
 	}
 
 	/* See the comment in tty_open_proc_set_tty(). */
-	if ((file->f_mode & FMODE_READ) == 0 && !capable(CAP_SYS_ADMIN)) {
-		ret = -EPERM;
-		goto unlock;
-	}
+	if ((file->f_mode & FMODE_READ) == 0 && !capable(CAP_SYS_ADMIN))
+		return -EPERM;
 
 	proc_set_tty(tty);
-unlock:
-	read_unlock(&tasklist_lock);
-	tty_unlock(tty);
-	return ret;
+
+	return 0;
 }
 
 /**
@@ -420,14 +397,8 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
  */
 struct pid *tty_get_pgrp(struct tty_struct *tty)
 {
-	unsigned long flags;
-	struct pid *pgrp;
-
-	spin_lock_irqsave(&tty->ctrl.lock, flags);
-	pgrp = get_pid(tty->ctrl.pgrp);
-	spin_unlock_irqrestore(&tty->ctrl.lock, flags);
-
-	return pgrp;
+	guard(spinlock_irqsave)(&tty->ctrl.lock);
+	return get_pid(tty->ctrl.pgrp);
 }
 EXPORT_SYMBOL_GPL(tty_get_pgrp);
 
-- 
2.56.1

