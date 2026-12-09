Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810335;
	b=lpU9oE/rctk10qa+IUNIMgJSyhR/mDpeZLDm9Pb6ridvFEEHygMhfpu+/IyAgAasS6Yv
	 lnkK+YSXQQnf3KBvebiMzTUBjZRfn0PINI7wTV4mdvU7rTJ+0W/EitgFuV7LQwGwOIXkf
	 hRsit6Z5b2gxGh5FKSB/blEvpZPlt5UwHu4RGav6TPxwZ6S0mCA0zl7xvacNWMFFbgX0V
	 e4GI+Iu3NA+50jIJHYqwdCmzM+940RQ0ZUP1ZEyliaRjpVfWjbviLsrW0XxJYJLWbdwN7
	 6YETJZMUSqzD5vTQw63Ty+KrZtlX7OvK7VhL9ixyWprjZ11Acgg+epeQB1gIXohU9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3IPwMiicbIGV8+pnp41HDusvCsbBqRzf/2Pev9H8ReY=;
	b=unHUwKU2sw/bP+QdjLtSBqYI7NG/9zdPp0lio+kyNT6NfvkywecOzICk/wj4Zw7A0pS4
	 wOG2/YwLxDd0NiE8yYa/SCiruFTsCC1qzzHRfkWMm8Ds/94lxmUCuX9ZSBgtiBikFPxhj
	 P6mmzkO0EIETWEb6AyMOgOi3DeJRbFFVTvEE+39b+6Q45CI0c7wjmBzVKDS5X7aKVW+4m
	 mm334tulBmEYAVf+e66jVEtIi2LN7Y0zGcCjNtz6dfSGvcKehlYZ2JMQD4IAO3+ghRR4a
	 jHP7MkOUVt9C0Xe1M/1IgLK8iOreZ3mtnBERfd9kozHs1tlq+lFHGDlO8k/UeZKY4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JTVV3U/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE57E606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTVV3U/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961DF1F00A13;
	Wed,  9 Dec 2026 09:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810335;
	bh=3IPwMiicbIGV8+pnp41HDusvCsbBqRzf/2Pev9H8ReY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTVV3U/5AV30vV2yPfBTzi8ytAsXITQldXFrdxuYdjBXy7xtMyUEy0N5OnLQuX3vo
	 Km4DKd1DCSUlbRIomwZ5lwHino/Jr7yYhVJu6blR+tS9VqTAJ1EkwkaqK4UTvIk92o
	 1lxSEF60CBNUbB62ot7VH4Pf9vFURZu7Iz5+cEBPKd0gGuHFxCBILHdQ99rnaTiRnw
	 9IyVPbpi3YfMUWbd879SqfO5v8UaPDqOqCVr5Hl44nwtMGIplKzLt5E14Zxvp5dKTn
	 y2jUX7zfmAoV6KZJypQG/nmgNXyRHAdE/iMJC+DBDlcBkYrrkPri3GuSc2JieGmQsd
	 joSLlcBU8wqeQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	William Hubbs <w.d.hubbs@gmail.com>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Markus Probst <markus.probst@posteo.de>,
	speakup@linux-speakup.org
Subject: [PATCH 06/10] tty: introduce and use tty_kopen_finish()
Date: Wed,  9 Dec 2026 10:58:35 +0100
Message-ID: <4757109ef801ed16c2e05ae5c9c0ff665901c903.1796810085.git.jirislaby@kernel.org>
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

Kernel users of ttys (speakup and serdev) obtain the tty locked from
tty_kopen_exclusive() or tty_init_dev(), respectively. Then they call
tty->ops->open(). On failure, they call tty->ops->close() (with the tty
still locked), unlock the tty by tty_unlock() and release the tty. On
success, they just unlock the tty. This mimics what tty_open() does for
ttys opened from userspace.

Similarly to tty_close() for the close path, there is no reason for
these drivers to know about the tty lock and the locking rules of
tty->ops->open(). So introduce tty_kopen_finish() which does exactly the
above in the tty layer:
* call tty->ops->open() (or fail with -ENODEV if there is none),
* on failure, call tty->ops->close(),
* on success, clear TTY_HUPPED (as tty_open() does),
* unlock the tty in both cases.
The caller is only responsible for releasing the tty on failure.

Convert speakup and serdev to it:
* speakup used to call get_termios() and tty_set_termios() with the tty
  locked. That is not needed, the termios are protected by
  tty::termios_rwsem, and TCSETS from userspace does not hold the tty
  lock either. serdev already sets the termios with the tty unlocked.
* serdev now checks the presence of the ->open() and ->close() hooks
  in the driver before allocating the tty. tty->ops is the driver's ops
  anyway. Clearing TTY_HUPPED on a freshly allocated tty is a no-op.

Also provide a !CONFIG_TTY stub next to the existing
tty_kopen_exclusive() one.

After this, neither tty_lock() nor tty_unlock() is used outside of the
tty core.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: William Hubbs <w.d.hubbs@gmail.com>
Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Markus Probst <markus.probst@posteo.de>
---
Cc: speakup@linux-speakup.org
---
 drivers/accessibility/speakup/spk_ttyio.c | 12 +------
 drivers/tty/serdev/serdev-ttyport.c       | 19 ++++-------
 drivers/tty/tty_io.c                      | 39 +++++++++++++++++++++--
 include/linux/tty.h                       |  3 ++
 4 files changed, 47 insertions(+), 26 deletions(-)

diff --git a/drivers/accessibility/speakup/spk_ttyio.c b/drivers/accessibility/speakup/spk_ttyio.c
index 1353302526e7..794c94b37c74 100644
--- a/drivers/accessibility/speakup/spk_ttyio.c
+++ b/drivers/accessibility/speakup/spk_ttyio.c
@@ -155,20 +155,12 @@ static int spk_ttyio_initialise_ldisc(struct spk_synth *synth)
 	if (IS_ERR(tty))
 		return PTR_ERR(tty);
 
-	if (tty->ops->open)
-		ret = tty->ops->open(tty, NULL);
-	else
-		ret = -ENODEV;
-
+	ret = tty_kopen_finish(tty);
 	if (ret) {
-		if (tty->ops->close)
-			tty->ops->close(tty, NULL);
-		tty_unlock(tty);
 		tty_kclose(tty);
 		return ret;
 	}
 
-	clear_bit(TTY_HUPPED, &tty->flags);
 	/* ensure hardware flow control is enabled */
 	get_termios(tty, &tmp_termios);
 	if (!(tmp_termios.c_cflag & CRTSCTS)) {
@@ -184,8 +176,6 @@ static int spk_ttyio_initialise_ldisc(struct spk_synth *synth)
 			pr_warn("speakup: Failed to set hardware flow control\n");
 	}
 
-	tty_unlock(tty);
-
 	mutex_lock(&speakup_tty_mutex);
 	speakup_tty = tty;
 	ret = tty_set_ldisc(tty, N_SPEAKUP);
diff --git a/drivers/tty/serdev/serdev-ttyport.c b/drivers/tty/serdev/serdev-ttyport.c
index ece7fa15658b..67b2476b6286 100644
--- a/drivers/tty/serdev/serdev-ttyport.c
+++ b/drivers/tty/serdev/serdev-ttyport.c
@@ -99,21 +99,17 @@ static int ttyport_open(struct serdev_controller *ctrl)
 	struct ktermios ktermios;
 	int ret;
 
+	if (!serport->tty_drv->ops->open || !serport->tty_drv->ops->close)
+		return -ENODEV;
+
 	tty = tty_init_dev(serport->tty_drv, serport->tty_idx);
 	if (IS_ERR(tty))
 		return PTR_ERR(tty);
 	serport->tty = tty;
 
-	if (!tty->ops->open || !tty->ops->close) {
-		ret = -ENODEV;
-		goto err_unlock;
-	}
-
-	ret = tty->ops->open(serport->tty, NULL);
+	ret = tty_kopen_finish(tty);
 	if (ret)
-		goto err_close;
-
-	tty_unlock(serport->tty);
+		goto err_release;
 
 	/* Bring the UART into a known 8 bits no parity hw fc state */
 	ktermios = tty->termios;
@@ -132,10 +128,7 @@ static int ttyport_open(struct serdev_controller *ctrl)
 
 	return 0;
 
-err_close:
-	tty->ops->close(tty, NULL);
-err_unlock:
-	tty_unlock(tty);
+err_release:
 	tty_release_struct(tty, serport->tty_idx);
 	serport->tty = NULL;
 
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 088e93aa29a3..95f890f99ad8 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1640,6 +1640,41 @@ void tty_kclose(struct tty_struct *tty)
 }
 EXPORT_SYMBOL_GPL(tty_kclose);
 
+/**
+ * tty_kopen_finish - open a tty's underlying device and unlock the tty
+ * @tty: tty device as returned (locked) from tty_kopen_exclusive() or
+ *	 tty_init_dev()
+ *
+ * Calls tty->ops->open() and unlocks @tty, so that callers don't have to deal
+ * with the tty lock themselves. If the open fails, tty->ops->close() is called
+ * too, as drivers expect it even after a failed open (cf. tty_open() and
+ * tty_release()).
+ *
+ * @tty is unlocked on return in both cases. On failure, the caller is supposed
+ * to release @tty by tty_kclose() or tty_release_struct(), respectively.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int tty_kopen_finish(struct tty_struct *tty)
+{
+	int ret = -ENODEV;
+
+	if (tty->ops->open)
+		ret = tty->ops->open(tty, NULL);
+
+	if (ret) {
+		if (tty->ops->close)
+			tty->ops->close(tty, NULL);
+	} else {
+		clear_bit(TTY_HUPPED, &tty->flags);
+	}
+
+	tty_unlock(tty);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(tty_kopen_finish);
+
 /**
  * tty_close - closes a tty's underlying device
  * @tty: tty device
@@ -1648,8 +1683,8 @@ EXPORT_SYMBOL_GPL(tty_kclose);
  * have to take tty_lock()/tty_unlock() themselves.
  *
  * This is the first step of tearing down a tty obtained by tty_init_dev() or
- * tty_kopen_exclusive()/tty_kopen_shared(); it is to be followed by
- * tty_release_struct() or tty_kclose(), respectively.
+ * tty_kopen_exclusive() and opened by tty_kopen_finish(); it is to be followed
+ * by tty_release_struct() or tty_kclose(), respectively.
  */
 void tty_close(struct tty_struct *tty)
 {
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 4283de471f09..87d43ad695fe 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -349,6 +349,7 @@ int __init tty_init(void);
 const char *tty_name(const struct tty_struct *tty);
 struct tty_struct *tty_kopen_exclusive(dev_t device);
 struct tty_struct *tty_kopen_shared(dev_t device);
+int tty_kopen_finish(struct tty_struct *tty);
 void tty_kclose(struct tty_struct *tty);
 void tty_close(struct tty_struct *tty);
 int tty_dev_name_to_number(const char *name, dev_t *number);
@@ -374,6 +375,8 @@ static inline const char *tty_name(const struct tty_struct *tty)
 { return "(none)"; }
 static inline struct tty_struct *tty_kopen_exclusive(dev_t device)
 { return ERR_PTR(-ENODEV); }
+static inline int tty_kopen_finish(struct tty_struct *tty)
+{ return -ENODEV; }
 static inline void tty_kclose(struct tty_struct *tty)
 { }
 static inline void tty_close(struct tty_struct *tty)
-- 
2.56.1

