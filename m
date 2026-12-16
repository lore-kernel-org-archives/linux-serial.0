Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409657;
	b=dcpkYcBLguJYKYcIAITlhDsh7xl86g1N/P0K82wQeOnZXHl79mCZWMIahMaRO3l8EqhW
	 YHmEa83eJnPC4y6LPIpgKA2EYDfOW6V7ABe15LgwxK+e/mo3H5EWBjelNXtEZsBikK2d3
	 hnt1+fUsF/Wt/wRvHAgDPjaOxrsYt+VAW1sCSoIZYhmNGEwfsRWikoPjNAlYEJTH4qmQh
	 mjUJ6i0qu2fDKlWkoh/TmT5SWF5MESr0Va6K+0O+SQKdhMkxIAAKFwC45NDMhYRMlPmEH
	 6+z1ijWp1LMU9GWfrNqVwCM5OXyh6pMh7euxWyLVqWQdrurLRoXIaqi/BGPb7K1hdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PcRGnKGb6t6ex8I4rljw9hxZdrYcnGyt2VjclgAAuCA=;
	b=Ts/n+Ji8SujgWyx3iGzoVzrSGon5zz2FAvAUdOIp6LbxVdwSeHb7v9JSCb2AhmZyRmRi
	 9D8AtnbtMUANTlQmaQXuv2l78XqrBcg6uwofuGJN3+bOnqGpVi/bVdBiZbueLrmsoqj93
	 4ldXwlaNY5clvPeE9MH38Qe3Z6bv8JVZLd+HMmDUuInezbIpJUfyuCAgUpkEh1A/1HycY
	 ejMNuLUePX1HcF+z2QbaIXppgqF6nNy8jBG4EUOFovDj3GR9JcOQYeNu/M1NWp+TX+uQz
	 ZKCe9Dh63ZraRFSzCAFNAk0JVgysKRuz8F6pKijK2qFL50zdo6yOHGuYdo2wR+zORiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+prMP0X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2971606A683
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+prMP0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D7C1F00936;
	Wed, 16 Dec 2026 08:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409656;
	bh=PcRGnKGb6t6ex8I4rljw9hxZdrYcnGyt2VjclgAAuCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R+prMP0XKZ+K7kMo9ovQKdA2QSYRZAXr3RDAVtKWa5Ey2HvktrJzX5XoTcB4ppGQB
	 HrhNu+KCFaZ80k4EFYNULNYOlTGUAuXGuQaj3OeILYJmD6evM035U1kyZKSvoXMtCj
	 nfUkHIAHh1bOQD8cv89O8N358BQVZFyo2bVq/ZGJD1HeEeY2UTJ/6f2K+nU3tAnD0s
	 tO8mQoP6VxNx0xoivTDKYVX1E6xW2O7JlHuEUADr0Eip68Z1JxkTdF2GZ7EDjp/4Yu
	 PAWQYWzMNc+U9ptbevnDtrQI0d7a6xqmrC/CM55E3RQRvq85AqzE+D84wHcJ3i/scY
	 3m/6ahHBYrfKQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 08/19] tty: tty_io: use guard()s
Date: Wed, 16 Dec 2026 09:27:10 +0100
Message-ID: <3a8aa92d6ff28f414d1cf4bfdab36d04fdbd213f.1797409533.git.jirislaby@kernel.org>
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

Convert the explicit lock/unlock pairs of files_lock, redirect_lock,
tty->ctrl.lock and tty_mutex to guard() and scoped_guard(). And use the
tty_current class in tty_vhangup_self() instead of an open-coded
get_current_tty()/tty_kref_put() pair.

The locked regions are unchanged. guard() is used only where the unlock
was the last statement of the function.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_io.c | 80 +++++++++++++++++++-------------------------
 1 file changed, 34 insertions(+), 46 deletions(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 5cb8083dd188..2c4b665f86ff 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -200,9 +200,8 @@ void tty_add_file(struct tty_struct *tty, struct file *file)
 	priv->tty = tty;
 	priv->file = file;
 
-	spin_lock(&tty->files_lock);
+	guard(spinlock)(&tty->files_lock);
 	list_add(&priv->list, &tty->tty_files);
-	spin_unlock(&tty->files_lock);
 }
 
 /**
@@ -226,9 +225,8 @@ static void tty_del_file(struct file *file)
 	struct tty_file_private *priv = file->private_data;
 	struct tty_struct *tty = priv->tty;
 
-	spin_lock(&tty->files_lock);
-	list_del(&priv->list);
-	spin_unlock(&tty->files_lock);
+	scoped_guard(spinlock, &tty->files_lock)
+		list_del(&priv->list);
 	tty_free_file(file);
 }
 
@@ -622,15 +620,15 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 
 	wake_up_interruptible(&tty->break_wait);
 
-	spin_lock_irq(&tty->ctrl.lock);
-	clear_bit(TTY_THROTTLED, &tty->flags);
-	clear_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
-	put_pid(tty->ctrl.session);
-	put_pid(tty->ctrl.pgrp);
-	tty->ctrl.session = NULL;
-	tty->ctrl.pgrp = NULL;
-	tty->ctrl.pktstatus = 0;
-	spin_unlock_irq(&tty->ctrl.lock);
+	scoped_guard(spinlock_irq, &tty->ctrl.lock) {
+		clear_bit(TTY_THROTTLED, &tty->flags);
+		clear_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
+		put_pid(tty->ctrl.session);
+		put_pid(tty->ctrl.pgrp);
+		tty->ctrl.session = NULL;
+		tty->ctrl.pgrp = NULL;
+		tty->ctrl.pktstatus = 0;
+	}
 
 	/*
 	 * If one of the devices matches a console pointer, we
@@ -702,13 +700,8 @@ EXPORT_SYMBOL(tty_vhangup);
  */
 void tty_vhangup_self(void)
 {
-	struct tty_struct *tty;
-
-	tty = get_current_tty();
-	if (tty) {
-		tty_vhangup(tty);
-		tty_kref_put(tty);
-	}
+	scoped_guard(tty_current)
+		tty_vhangup(scoped_current_tty());
 }
 
 /**
@@ -1081,10 +1074,9 @@ ssize_t redirected_tty_write(struct kiocb *iocb, struct iov_iter *iter)
 {
 	struct file *p = NULL;
 
-	spin_lock(&redirect_lock);
-	if (redirect)
-		p = get_file(redirect);
-	spin_unlock(&redirect_lock);
+	scoped_guard(spinlock, &redirect_lock)
+		if (redirect)
+			p = get_file(redirect);
 
 	/*
 	 * We know the redirected tty is just another tty, we can
@@ -1499,9 +1491,8 @@ static void release_one_tty(struct work_struct *work)
 	tty_driver_kref_put(driver);
 	module_put(owner);
 
-	spin_lock(&tty->files_lock);
-	list_del_init(&tty->tty_files);
-	spin_unlock(&tty->files_lock);
+	scoped_guard(spinlock, &tty->files_lock)
+		list_del_init(&tty->tty_files);
 
 	put_pid(tty->ctrl.pgrp);
 	put_pid(tty->ctrl.session);
@@ -1633,10 +1624,9 @@ void tty_kclose(struct tty_struct *tty)
 	 * The release_tty function takes care of the details of clearing
 	 * the slots and preserving the termios structure.
 	 */
-	mutex_lock(&tty_mutex);
+	guard(mutex)(&tty_mutex);
 	tty_port_set_kopened(tty->port, 0);
 	release_tty(tty, tty->index);
-	mutex_unlock(&tty_mutex);
 }
 EXPORT_SYMBOL_GPL(tty_kclose);
 
@@ -1717,9 +1707,8 @@ void tty_release_struct(struct tty_struct *tty, int idx)
 	 * The release_tty function takes care of the details of clearing
 	 * the slots and preserving the termios structure.
 	 */
-	mutex_lock(&tty_mutex);
+	guard(mutex)(&tty_mutex);
 	release_tty(tty, idx);
-	mutex_unlock(&tty_mutex);
 }
 EXPORT_SYMBOL_GPL(tty_release_struct);
 
@@ -2234,7 +2223,6 @@ static __poll_t tty_poll(struct file *filp, poll_table *wait)
 static int __tty_fasync(int fd, struct file *filp, int on)
 {
 	struct tty_struct *tty = file_tty(filp);
-	unsigned long flags;
 	int retval = 0;
 
 	if (tty_paranoia_check(tty, file_inode(filp), "tty_fasync"))
@@ -2254,16 +2242,16 @@ static int __tty_fasync(int fd, struct file *filp, int on)
 		enum pid_type type;
 		struct pid *pid;
 
-		spin_lock_irqsave(&tty->ctrl.lock, flags);
-		if (tty->ctrl.pgrp) {
-			pid = tty->ctrl.pgrp;
-			type = PIDTYPE_PGID;
-		} else {
-			pid = task_pid(current);
-			type = PIDTYPE_TGID;
+		scoped_guard(spinlock_irqsave, &tty->ctrl.lock) {
+			if (tty->ctrl.pgrp) {
+				pid = tty->ctrl.pgrp;
+				type = PIDTYPE_PGID;
+			} else {
+				pid = task_pid(current);
+				type = PIDTYPE_TGID;
+			}
+			get_pid(pid);
 		}
-		get_pid(pid);
-		spin_unlock_irqrestore(&tty->ctrl.lock, flags);
 		__f_setown(filp, pid, type, 0);
 		put_pid(pid);
 		retval = 0;
@@ -2411,10 +2399,10 @@ static int tioccons(struct file *file)
 	if (file->f_op->write_iter == redirected_tty_write) {
 		struct file *f;
 
-		spin_lock(&redirect_lock);
-		f = redirect;
-		redirect = NULL;
-		spin_unlock(&redirect_lock);
+		scoped_guard(spinlock, &redirect_lock) {
+			f = redirect;
+			redirect = NULL;
+		}
 		if (f)
 			fput(f);
 		return 0;
-- 
2.56.1

