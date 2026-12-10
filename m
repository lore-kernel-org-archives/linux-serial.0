Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890859;
	b=IMpcfRuSDsyK9wb7CCXbSwAVWrqZk7RJdg0r6CK6h/DGokgDn3xwvE9dRrE3Wjzl6uRd
	 oj44EDPhA0MxqI45CNPGr+g18fpPDRbqSYQOHIBTZgDKvimG9x3kCFfV4f7ChYKD5Hwok
	 uAA4/ZvTR1pZOHItxOpIN9WA3fS4MNvBFEHfV3un+Nuzw36KCmRmMZOxczr57sQN6nc+b
	 L0sz6RxlbWXAKivpBk80x+VI7n7nhbnzXnNRLAzeEzvpD6fxzgdyOxhTsUKCoxrNE03ux
	 KnaRayxfXZ6w6QD9prvNrD6K+lSmOU56CDzTvtSdeX9RLwjD+44ZXOLlyx5eISJSQjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	b=URYzF80ZeKYHJPlyMAHlvX7dt4w6CH7xv2VF7rJIRI/mSNaZzrLLAT1KjedkVHSxRsCj
	 X1jtnHjLWTsfPED7Yz234/LXRa4KQKa0qKshf5M8OOxKJkxLVhytXecwO0bPQyqIcxMwt
	 5nMOYV91xhAqbgV8lGi0XJyyNYpulOxNoeF5r/AdDo171R+4nxyHNv+1KTQUG5J0avoOF
	 8zgjrhWSH6z8QTIktMXoaPC1p1CBfl0bK1B3JmStNMOMuy24VhvqHPFJOkcYvN6lQVMRc
	 gUooK8tnrmGOcfH7iTtUW89oOjBjIItk3/+qDY4gEJ9v8E9zkgOQPupjvt2MB13TDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0CkCWq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E27606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0CkCWq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC161F00936;
	Thu, 10 Dec 2026 08:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890859;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g0CkCWq6HA1ogBGdSba8g6yOXbqm0a55vSr/oXby5R/dIsbLXr54bGcr/vy5uzPVC
	 eJrU04uxX5ojVTFzzjbJjierBMVhBPByVpwZcKmyhcKlfCvqaYyVzeLx2EiSs+Pftg
	 uM/dD0Uo29kEpxEaGfvxh65s63UR/oi+ckUOgoP0r/T34IHRRRjL5XCfpdb1Umrutr
	 Ngn4GBqA7uK7sGA2AW/wQTBYLZCXHvv2oUdr4msalXf8K4lcLxqs/xJu7VjiLavyO0
	 +eiNxErzB0IRzaq5zVxn8QZOtwihXSAvNHcIjxItYOjG9uYP3QT+IqaMIPti0QQyoj
	 WJyodv9EHJ+1Q==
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
Subject: [PATCH v2 06/11] tty: introduce and use tty_close()
Date: Thu, 10 Dec 2026 09:20:39 +0100
Message-ID: <b607906e2e2509dd8aa576674d16f50dd42cd392.1796890694.git.jirislaby@kernel.org>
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

Kernel users of ttys (speakup and serdev) open a tty using
tty_kopen_*() or tty_init_dev() and close it again by:

	tty_lock(tty);
	if (tty->ops->close)
		tty->ops->close(tty, NULL);
	tty_unlock(tty);

followed by tty_kclose() or tty_release_struct(), respectively. This
mimics what tty_release() does for ttys opened from userspace.

There is no reason for these drivers to know about tty_lock() and the
locking rules of tty->ops->close(). So introduce tty_close(), a wrapper
doing exactly the above in the tty layer and convert all three such
sites to it.

Also provide a !CONFIG_TTY stub next to the existing tty_kclose() one.

After this, there is no tty_lock() user outside of the tty core. The
open counterpart is introduced in the next patch, so that drivers need
not call tty_unlock() either.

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
 drivers/accessibility/speakup/spk_ttyio.c | 13 ++-----------
 drivers/tty/serdev/serdev-ttyport.c       |  5 +----
 drivers/tty/tty_io.c                      | 20 ++++++++++++++++++++
 include/linux/tty.h                       |  3 +++
 4 files changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/accessibility/speakup/spk_ttyio.c b/drivers/accessibility/speakup/spk_ttyio.c
index 30182448f626..1353302526e7 100644
--- a/drivers/accessibility/speakup/spk_ttyio.c
+++ b/drivers/accessibility/speakup/spk_ttyio.c
@@ -203,11 +203,7 @@ static int spk_ttyio_initialise_ldisc(struct spk_synth *synth)
 
 	pr_err("speakup: Failed to set N_SPEAKUP on tty\n");
 
-	tty_lock(tty);
-	if (tty->ops->close)
-		tty->ops->close(tty, NULL);
-	tty_unlock(tty);
-
+	tty_close(tty);
 	tty_kclose(tty);
 
 	return ret;
@@ -359,12 +355,7 @@ void spk_ttyio_release(struct spk_synth *in_synth)
 	if (tty == NULL)
 		return;
 
-	tty_lock(tty);
-
-	if (tty->ops->close)
-		tty->ops->close(tty, NULL);
-
-	tty_unlock(tty);
+	tty_close(tty);
 	tty_kclose(tty);
 
 	in_synth->dev = NULL;
diff --git a/drivers/tty/serdev/serdev-ttyport.c b/drivers/tty/serdev/serdev-ttyport.c
index b6638f9f40d2..ece7fa15658b 100644
--- a/drivers/tty/serdev/serdev-ttyport.c
+++ b/drivers/tty/serdev/serdev-ttyport.c
@@ -149,10 +149,7 @@ static void ttyport_close(struct serdev_controller *ctrl)
 
 	clear_bit(SERPORT_ACTIVE, &serport->flags);
 
-	tty_lock(tty);
-	if (tty->ops->close)
-		tty->ops->close(tty, NULL);
-	tty_unlock(tty);
+	tty_close(tty);
 
 	tty_release_struct(tty, serport->tty_idx);
 	serport->tty = NULL;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 913484fcf8f5..088e93aa29a3 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1640,6 +1640,26 @@ void tty_kclose(struct tty_struct *tty)
 }
 EXPORT_SYMBOL_GPL(tty_kclose);
 
+/**
+ * tty_close - closes a tty's underlying device
+ * @tty: tty device
+ *
+ * Calls tty->ops->close() while holding the tty lock, so that callers don't
+ * have to take tty_lock()/tty_unlock() themselves.
+ *
+ * This is the first step of tearing down a tty obtained by tty_init_dev() or
+ * tty_kopen_exclusive()/tty_kopen_shared(); it is to be followed by
+ * tty_release_struct() or tty_kclose(), respectively.
+ */
+void tty_close(struct tty_struct *tty)
+{
+	tty_lock(tty);
+	if (tty->ops->close)
+		tty->ops->close(tty, NULL);
+	tty_unlock(tty);
+}
+EXPORT_SYMBOL_GPL(tty_close);
+
 /**
  * tty_release_struct - release a tty struct
  * @tty: tty device
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97ceb..4283de471f09 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -350,6 +350,7 @@ const char *tty_name(const struct tty_struct *tty);
 struct tty_struct *tty_kopen_exclusive(dev_t device);
 struct tty_struct *tty_kopen_shared(dev_t device);
 void tty_kclose(struct tty_struct *tty);
+void tty_close(struct tty_struct *tty);
 int tty_dev_name_to_number(const char *name, dev_t *number);
 #else
 static inline void tty_kref_put(struct tty_struct *tty)
@@ -375,6 +376,8 @@ static inline struct tty_struct *tty_kopen_exclusive(dev_t device)
 { return ERR_PTR(-ENODEV); }
 static inline void tty_kclose(struct tty_struct *tty)
 { }
+static inline void tty_close(struct tty_struct *tty)
+{ }
 static inline int tty_dev_name_to_number(const char *name, dev_t *number)
 { return -ENOTSUPP; }
 #endif
-- 
2.56.1

