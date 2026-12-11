Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979832;
	b=OuaFAl1SzAdv+MIOF9+yj8U4HyemmXW7LLuQe0495F8TeJxB3kKqumZYmKcKnv0gJTMa
	 0yzreCOcizDBWYw4lMsYoXtwtc/HBXGPoipCE/CLmrht8vMex65R+1tXlTSdOBETuGl3A
	 l2VETNeirn4vQSYm2UkDsc2PhKobut6t92ZG8+6r+Mwx21cYtdwxCu6yQBD+Mv8CdjHxj
	 KFW+C5YxdajqCjB1cMUjqbvsTGSSI2OWglYqmbg9u5vhekTSGMivEydNFEhiy01FNRK6t
	 pLpIBv6ZZlmUe5YeoRbNVATAIOG8A3aO/WCK+hEr/9RluGwQFZH0C7F7QK7wwIkOLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z2UGxXIGTnXoCZww7szhLeUWBFuV0FNr51MRrwVm8V8=;
	b=CAej1LR/0Ic3T5RMpqHADlQHay71DGIGWJsjcqOWXHdf5IV4xbIfnvsW1Ik4P002BeF5
	 F64JjGw22T6LVKN+GcFgBbDf3QPQq4hnTjCseQE953xqEe4HmJ3Z3t9/kz2Ztkikul5Ej
	 wPeZV9Vu/8XTetEO+HjeFQRgIdqvv29NvzJHrlqEDSdeDnMaOVnXGuV6Gq4042y+SDJth
	 dEs0L19jmNKeAHT2lnrdNwIhf5/BRFrLU0WLUIKtJJanJAJgTxmtydqFQjxCcgOi9Yvbm
	 p9S2TyDlGxy15y9OnRr5s/D+N57HpDlCR/GXRDp1FcKEksfUl9aUWHail22HPbCSPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqCwrKPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A887E606A695
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqCwrKPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9151F0092B;
	Fri, 11 Dec 2026 09:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979832;
	bh=Z2UGxXIGTnXoCZww7szhLeUWBFuV0FNr51MRrwVm8V8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IqCwrKPEUO52ItBvwn4TnCDvsMRr6dtJKctzySEA2dFQppM2uMbL9pyYuIQLGezNp
	 Nl3SyV2FxDYbJgGPVC2HDmLeI99X0hcMOF4gReI8so42WauYg/l0RB0Ps6K8PKOM5n
	 DSHbHnlLpHkZJWTTR+R6sscu7XcXTuSytbG/2sYMdqc7sgS+tZPfu9qlxPhP1TC1uv
	 N9jQWG1iPFUoW4DRhQGCu7AdfEdx6+S2DJyAMHrkU3lcBUC7xO/ZbFiiRvt+7NhakW
	 b0mgTGWBwgHLjhK03mnbGaICZFy3U0mhbJnTTr/vchu/qd6en4gTizWTQq2x686dUP
	 YmIx5QqdDG52w==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v3 10/11] tty: use tty_lock() where no reference is needed
Date: Fri, 11 Dec 2026 10:03:30 +0100
Message-ID: <6b0d1e68729a31009d4701d7fb137f700f84bd0f.1796975541.git.jirislaby@kernel.org>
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

Convert all tty_lock_ref() users where the tty is guaranteed to stay
alive by other means to the no-reference variants introduced in the
previous patch:

* tty_close(): the kernel user holds the tty from tty_kopen_exclusive()
  or tty_init_dev().
* tty_fasync(), tiocsctty(), tty_set_ldisc(): called on an open file or
  by a kernel user holding the tty.
* disassociate_ctty(): the tty is held via get_current_tty().
* tty_port_block_til_ready(): called from ->open() with the tty locked,
  so the tty is held by the opener. Here, the unlock and relock around
  schedule() only needlessly juggled with the reference.

tty_release() is kept with tty_lock_ref(), as is tty_lock_slave() in
there. In a non-final close, tty->count is decremented in the locked
section, so after that nothing else holds the tty: a concurrent final
close of the other end of a pty pair can free it as soon as it obtains
the lock. But mutex_unlock() may still touch the mutex after another
task obtained it (see Documentation/locking/mutex-design.rst). The
reference dropped only after mutex_unlock() prevents that
use-after-free.

__tty_hangup() is kept with tty_lock_ref(). The synchronous callers hold
a reference (tty_vhangup_self(), tty_vhangup_session(), drivers via
tty_port_tty_get()), but the hangup work (do_tty_hangup()) does not. It
is flushed before the final put in tty_release_struct() and
tty_kclose(), but a driver can still schedule it by tty_hangup() later
(racing with the final close) and drop its own reference before the
work runs. The reference taken by tty_lock_ref() then at least keeps
the tty alive for the locked section. Fixing the hangup work lifetime
properly is out of scope of this series.

The open paths need special care, as they return the tty locked and
tty_open() unlocks it by tty_unlock_ref(), i.e. drops a reference:

* tty_open_current_tty() took a reference by tty_lock_ref() and
  immediately dropped the one from get_current_tty(). Instead, just lock
  the tty without a reference and pass the one from get_current_tty() to
  the caller.
* tty_open_by_driver() did the same with the reference from
  tty_driver_lookup_tty(). Now it keeps that one too, and drops it
  explicitly in the error paths.
* tty_init_dev() stays with tty_lock_ref() as there is no other
  reference to pass to the caller.

Update the stale note in the tty_open() kernel-doc accordingly. It
talked about unlock/lock cases without a reference being safe due to
tty_mutex, which does not hold since the tty lock became per-tty.

The net effect on the refcount is zero in all cases. But now it is
clearly visible that only the open, release and hangup paths need a
reference to be taken along with the lock.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_io.c      | 27 ++++++++++++---------------
 drivers/tty/tty_jobctrl.c |  8 ++++----
 drivers/tty/tty_ldisc.c   |  4 ++--
 drivers/tty/tty_port.c    |  4 ++--
 4 files changed, 20 insertions(+), 23 deletions(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index bc9ebf4c7d41..5cb8083dd188 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1688,10 +1688,9 @@ EXPORT_SYMBOL_GPL(tty_kopen_finish);
  */
 void tty_close(struct tty_struct *tty)
 {
-	tty_lock_ref(tty);
+	guard(tty_lock)(tty);
 	if (tty->ops->close)
 		tty->ops->close(tty, NULL);
-	tty_unlock_ref(tty);
 }
 EXPORT_SYMBOL_GPL(tty_close);
 
@@ -1908,8 +1907,7 @@ static struct tty_struct *tty_open_current_tty(dev_t device, struct file *filp)
 
 	filp->f_flags |= O_NONBLOCK; /* Don't let /dev/tty block */
 	/* noctty = 1; */
-	tty_lock_ref(tty);
-	tty_kref_put(tty);	/* safe to drop the kref now */
+	tty_lock(tty);
 
 	retval = tty_reopen(tty);
 	if (retval < 0) {
@@ -2086,9 +2084,9 @@ static struct tty_struct *tty_open_by_driver(dev_t device,
 			goto out;
 		}
 		mutex_unlock(&tty_mutex);
-		retval = tty_lock_interruptible_ref(tty);
-		tty_kref_put(tty);  /* drop kref from tty_driver_lookup_tty() */
+		retval = tty_lock_interruptible(tty);
 		if (retval) {
+			tty_kref_put(tty);
 			if (retval == -EINTR)
 				retval = -ERESTARTSYS;
 			tty = ERR_PTR(retval);
@@ -2096,7 +2094,8 @@ static struct tty_struct *tty_open_by_driver(dev_t device,
 		}
 		retval = tty_reopen(tty);
 		if (retval < 0) {
-			tty_unlock_ref(tty);
+			tty_unlock(tty);
+			tty_kref_put(tty);
 			tty = ERR_PTR(retval);
 		}
 	} else { /* Returns with the tty_lock held for now */
@@ -2129,7 +2128,8 @@ static struct tty_struct *tty_open_by_driver(dev_t device,
  *  * @tty->count should protect the rest.
  *  * ->siglock protects ->signal/->sighand
  *
- * Note: the tty_unlock/lock cases without a ref are only safe due to %tty_mutex
+ * Note: tty_open_current_tty() and tty_open_by_driver() return the tty locked
+ * and with a reference. Both are dropped by tty_unlock_ref().
  */
 static int tty_open(struct inode *inode, struct file *filp)
 {
@@ -2274,15 +2274,12 @@ static int __tty_fasync(int fd, struct file *filp, int on)
 
 static int tty_fasync(int fd, struct file *filp, int on)
 {
-	struct tty_struct *tty = file_tty(filp);
-	int retval = -ENOTTY;
+	guard(tty_lock)(file_tty(filp));
 
-	tty_lock_ref(tty);
-	if (!tty_hung_up_p(filp))
-		retval = __tty_fasync(fd, filp, on);
-	tty_unlock_ref(tty);
+	if (tty_hung_up_p(filp))
+		return -ENOTTY;
 
-	return retval;
+	return __tty_fasync(fd, filp, on);
 }
 
 static bool tty_legacy_tiocsti __read_mostly = IS_ENABLED(CONFIG_LEGACY_TIOCSTI);
diff --git a/drivers/tty/tty_jobctrl.c b/drivers/tty/tty_jobctrl.c
index a4698a02bde4..37929fb56174 100644
--- a/drivers/tty/tty_jobctrl.c
+++ b/drivers/tty/tty_jobctrl.c
@@ -304,14 +304,14 @@ void disassociate_ctty(int on_exit)
 	if (tty) {
 		unsigned long flags;
 
-		tty_lock_ref(tty);
+		tty_lock(tty);
 		spin_lock_irqsave(&tty->ctrl.lock, flags);
 		put_pid(tty->ctrl.session);
 		put_pid(tty->ctrl.pgrp);
 		tty->ctrl.session = NULL;
 		tty->ctrl.pgrp = NULL;
 		spin_unlock_irqrestore(&tty->ctrl.lock, flags);
-		tty_unlock_ref(tty);
+		tty_unlock(tty);
 		tty_kref_put(tty);
 	}
 
@@ -366,7 +366,7 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 {
 	int ret = 0;
 
-	tty_lock_ref(tty);
+	tty_lock(tty);
 	read_lock(&tasklist_lock);
 
 	if (current->signal->leader &&
@@ -407,7 +407,7 @@ static int tiocsctty(struct tty_struct *tty, struct file *file, int arg)
 	proc_set_tty(tty);
 unlock:
 	read_unlock(&tasklist_lock);
-	tty_unlock_ref(tty);
+	tty_unlock(tty);
 	return ret;
 }
 
diff --git a/drivers/tty/tty_ldisc.c b/drivers/tty/tty_ldisc.c
index 23bb923734b1..27fe8236f662 100644
--- a/drivers/tty/tty_ldisc.c
+++ b/drivers/tty/tty_ldisc.c
@@ -525,7 +525,7 @@ int tty_set_ldisc(struct tty_struct *tty, int disc)
 	if (IS_ERR(new_ldisc))
 		return PTR_ERR(new_ldisc);
 
-	tty_lock_ref(tty);
+	tty_lock(tty);
 	retval = tty_ldisc_lock(tty, 5 * HZ);
 	if (retval)
 		goto err;
@@ -591,7 +591,7 @@ int tty_set_ldisc(struct tty_struct *tty, int disc)
 	tty_buffer_restart_work(tty->port);
 err:
 	tty_ldisc_put(new_ldisc);	/* drop the extra reference */
-	tty_unlock_ref(tty);
+	tty_unlock(tty);
 	return retval;
 }
 EXPORT_SYMBOL_GPL(tty_set_ldisc);
diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 659a41de7f22..4ca4796d1309 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -591,9 +591,9 @@ int tty_port_block_til_ready(struct tty_port *port,
 			retval = -ERESTARTSYS;
 			break;
 		}
-		tty_unlock_ref(tty);
+		tty_unlock(tty);
 		schedule();
-		tty_lock_ref(tty);
+		tty_lock(tty);
 	}
 	finish_wait(&port->open_wait, &wait);
 
-- 
2.56.1

