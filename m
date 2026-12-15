Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321971;
	b=lmfPDBavJDlKuAyRDmkZXM73MzUUN0STyCe2gqeXww6X2TY86bEFp/dGp0tPs2T9ydAJ
	 VcCvf9t2SGZkMFSPBtVu0c7H6nidH/wWFixRpNcqpqacQ7EeLcyY4DSi+9x20MqCehVpv
	 bEKW0gCvtoQcs3yNXziZoTqmUhTiv4t/5YECkhqWzUSsAEjKHJ34DehQMRf+xIgV8VEJZ
	 SGFykNINnZ+oAICuz2Y9spjqiA0Wk662zYBhUffyVvn46R5ASUghCIyCaJvK5tr7IJn/t
	 QG8FtsfqnqkmIok9Ju7S4Kwoz+Dxr3oqcJbbFFfadnZIFdZJJIbLHNeJJWMtLdJ0HRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UPXt2yPcIqlenL6ZazNDMfFyNKC7MIm73uMfE32ZmUA=;
	b=fV0cFCxyesZ4rO4J7QCwxteqg6SN7VPhe/2iEFYx6FlwytH9uh7B0gT4sYrhY9O1spq+
	 0utE7T/MosWFUPptE303/8AP3noxT1N1fGJ/Ct++rA0GfRtq+gKiRL0ErPSNNa5ODKc14
	 S4QLMuBZ/aKeigH5EgWJGOR3QSj1BZWCQxpaNJihQwSBb6wPWgGOJIRwtotqrnyTYMoY7
	 sNmvYdY7QeZqOdT3BToy0xX71ecRnnxZbC+Sco9vkrZOWU4SQfTsn3N9GzlVQCwt0MoOm
	 N0zOkS9uInDgK89i/Boywb8GaQ8ExyqVvNEGe9SzQHYuBubN05s7v1on82iZ5GvGfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byhuip1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEE9606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byhuip1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14D41F01564;
	Tue, 15 Dec 2026 08:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321970;
	bh=UPXt2yPcIqlenL6ZazNDMfFyNKC7MIm73uMfE32ZmUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=byhuip1lZlfHafeUpuF+PuCI+SG3gk5/eldTgslaBrX97mxi2DZ5oNwrC11vq6k9c
	 t3vs+MDEtuP+9i1dgkPvAVGlSFTfGfemyDiIgUELYQS4rnUufLCMAv3vY+6NKDvor9
	 FXgk76Y1uJYGY0zXtGJlwEbvJYx8NtipYfn9HQS4n1AWrX/e5DmPIEH+9l6bszqXTa
	 6ig1STmy0oOEKy1elRcsRSNoGruZruUzA9dIPq799I7rCBqOP6CxKaH18WYQ4rnyvD
	 4iMFeSygMeWOkhzpOOeaoO/9ngd1PnWUc3kTMkqgcUjVW2arMj9wErP/uRCMjLDumV
	 tZBo02Qsq8Okw==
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
Subject: [PATCH v4 1/5] tty: introduce and use tty_kopen_finish()
Date: Tue, 15 Dec 2026 09:06:00 +0100
Message-ID: <20e94d3de4ffed593bb1a44917eae1c5bcaa9bca.1797321601.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797321601.git.jirislaby@kernel.org>
References: <cover.1797321601.git.jirislaby@kernel.org>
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
index bd5c7a4b6a06..69fe922f2e22 100644
--- a/drivers/tty/serdev/serdev-ttyport.c
+++ b/drivers/tty/serdev/serdev-ttyport.c
@@ -108,6 +108,9 @@ static int ttyport_open(struct serdev_controller *ctrl)
 	struct ktermios ktermios;
 	int ret;
 
+	if (!serport->tty_drv->ops->open || !serport->tty_drv->ops->close)
+		return -ENODEV;
+
 	mutex_lock(&serport->lock);
 
 	if (test_bit(SERPORT_ACTIVE, &serport->flags)) {
@@ -122,16 +125,9 @@ static int ttyport_open(struct serdev_controller *ctrl)
 	}
 	serport->tty = tty;
 
-	if (!tty->ops->open || !tty->ops->close) {
-		ret = -ENODEV;
-		goto err_tty_unlock;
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
@@ -154,10 +150,7 @@ static int ttyport_open(struct serdev_controller *ctrl)
 
 	return 0;
 
-err_close:
-	tty->ops->close(tty, NULL);
-err_tty_unlock:
-	tty_unlock(tty);
+err_release:
 	tty_release_struct(tty, serport->tty_idx);
 	serport->tty = NULL;
 err_flags_unlock:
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

