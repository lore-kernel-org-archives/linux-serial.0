Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810333;
	b=JJ8I8XX8hRD3UZLMmPzMJxCnAJRut8vEXPGAor8BmI1hmRbQ3synuk+ZWtM9039l9An6
	 oMsL0wTb++igyrFhUYzo3gEydBTnaoVV+C90nuGVv7UCYSaCUwD/o2aFk82NS2C1c3k0D
	 R6L5/64OSOJXmPpKNzp2ct+NSzwthInJbdV37bXrCOsOPBMmKBKhhLLugJJkrvNiIi+YQ
	 BU4R9n+vE6DZrFfWjAhepRfZK2WKGTZQJ0AqCkthW8xR64HHh+4YIFLw+zGtMIPgRD9j2
	 8aaYdNxLdR3a73Wbw5qetvoqeVh0kTcc05DO3HvsRkGefmypW41mNMM/WgVfUfMP/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	b=VRZkXvIHclVdMxtQRRFPQQjx41CR2j7+Z0UqEuGIehOITIWzTbx7lZhnwWJx10ippF01
	 GCmto/6FK1K6FU+G97fCuPKJ+U5NENezQ0enfuj4FxkTrFzOBxtslYJJq7ZrEhyYsWmF2
	 gD0VKiuPKBLIOvVv3vRKSdp6MNLVdipNpMcGLND3NQBR9+B8hwkzioQI7zzbfZwhWyhu3
	 ohAPecoPJMmxAHopsjLnhO4euQLVJVtyPn5heIVULcswiIf3MByWxxfNvUbmB8DkYDyoZ
	 MgFv9guYgwxQqcv1lUKWRsG+vGZUwlQYx9+HET1c/75Hmyf/27pZyOG+hkGQM4uOjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOu0QXm7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910C6606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOu0QXm7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4497F1F00A04;
	Wed,  9 Dec 2026 09:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810333;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TOu0QXm78kWfqZYfsidlQjo3PDEyzTjLPKNE1R9AlUbtl/3QkhtOXPIXhJL73EFNk
	 EoFIHkvpWLKecEEW+r8uUoZWN4AI6Stl/zTsKG46CSyUQ1vy2gRou48O35+24HPtNr
	 v5/aqIGD2X8VlnduALDF1/uMyTinYC4SF+MyPdLJToKJEjW1bVYxx6RIIv0ZNZoGYq
	 R4KGm/TFWKNPa9Elyuh9pT/YLaSawoa9A1OM/zIq8UaEZfcd1nCaUm4O731L3T1I2+
	 xIlg8Ta6+nDoA7S4ROuwzk5MDfyoFpua+OUc/ZBZc/gwsmwZex3bvjJBmld69WbE64
	 NsSmyaihMUnTw==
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
Subject: [PATCH 05/10] tty: introduce and use tty_close()
Date: Wed,  9 Dec 2026 10:58:34 +0100
Message-ID: <d0c65a6d4e4beeae53373da14af4e1e559a8b9de.1796810085.git.jirislaby@kernel.org>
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

