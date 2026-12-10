Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890861;
	b=13SlMsiPSb4WhHisxt50QcX2rDQfS9kqKLIVc97jer0mNH5SRxEfYi40Qv2XO6zJZDLO
	 XgpCABM9ZxmDCvxRj5Jiih/hMcjv8xZ9C+ShIX8vnOpcBM+LpKg5MtNahE3q86VKWl9Ru
	 g3sNV5flOiuwLKT6Lb9Jqb6+M6vk0WbX9kLjMtyOIvu1ESrjOyAuvh10nwUPc2dXPpngv
	 +WkQ794FJiZiO9jgmgp8XB6yJoxf3mpqvX6rwPN6cSGFqUEjT19jXTwr8KQ7uIL32tUpt
	 1r8PRUDgeKfcvmYyyD0MnRQINt/EnU/plXdQdEJzq29I1lBy8aEhSdfa71btwSLSERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3IPwMiicbIGV8+pnp41HDusvCsbBqRzf/2Pev9H8ReY=;
	b=v9552ruYNHNwdDEN6itXRa7jNh59+oyureO6fVNGAoZhjLSOqHSBphZIozZUFtR4QcsE
	 P3YTL9rNesBVd9jZnQIsCeEBeKcCr6sGKAvbp9jDBL1tE8wO7xwzFDpNqw4L2lcO/oVj/
	 Nsh9PdL/ygPXyjvA/oWYw/Z+v4ex0DICeW3PvmOrYLK03NR0bIiFMmTcAHWb2Q/0w9Isn
	 fN+eXMDGJjFZudn3jOV6/kmg4s94GZY/S+zSZgLoHvY6mgWKr3HxWLAMNz8jSeGcsVJJi
	 CBFGK/+RaLdkElFaR76NZu95cwcpMd3Xa5KtUQk40HS3rNjLkNlQQGUQ2qqsZFNF86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNTDuOzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B58606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNTDuOzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCF41F00A04;
	Thu, 10 Dec 2026 08:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890861;
	bh=3IPwMiicbIGV8+pnp41HDusvCsbBqRzf/2Pev9H8ReY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YNTDuOzmNr2ajw0qVEVrRarwqJLH6OTPs7kA8vACPNAKE1wA12p1zXEc+a/qr6sJT
	 3coY3yhz5uo0CjsPBXQbwJ6oLZr0YkmQnEi3ERRYvD/O+df5VZXWssY9TYUYiQuHzJ
	 uAO9IIep/GGwo/6gv/C5dXcQdiloGEtzlL0iQq9TEHu8vgTF7mIgj/awr1YW1qI83Q
	 r6SToyUtfnUrqKj7ZtN3CuKY7uKNQemSpfUzaFiH5BnLT72v1z3VxGPrSRlS917tZl
	 18aD4lkyRhdDVnHtj4XOooeMaFDiuyHz11u6NriWvU717RxKmVP1y78p2rJwx+yyZq
	 Gey3WewEW4uVg==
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
Subject: [PATCH v2 07/11] tty: introduce and use tty_kopen_finish()
Date: Thu, 10 Dec 2026 09:20:40 +0100
Message-ID: <c83e4af4a32ff3422582eabc64393e13e87ca1c7.1796890694.git.jirislaby@kernel.org>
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

