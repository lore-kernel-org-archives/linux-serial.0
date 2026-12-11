Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979826;
	b=y1ek+A3uf09JliSZ148XpiPKrTvKPkGxoikKv85rp8VafNOnT7N/55YEW/a+fePkib3O
	 cnRI3XjfpKnfmw1DJLA31acGC0qXj3WZQGo1XCS9trV2XS6PIM3bfKZ5UhSs3inAVAMb3
	 wGSik+0QJHZZyLLMf9bg9YB7Dwr2ofNftHE0qiBxD0ODhQkKX+bQnJZOZpbQW9pM86O2C
	 Ou5RU8dfceJmfo9f4+diWUDY8+HfZvU0oi+sNcpHecfQlCCvFePZk32Nz+3oEb5rdjNze
	 W3P6EpA4uZbJ7oMqn94aI1ulkiZdUZw8nGqR9wipMr8KObOd6ZMHxGoVgGnHcgr72Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	b=auQUv401S9x36iLft9GrNrjXGlhnaxC8Eq+Z/U7oXzU3S/eDnfvxiNf4ibjUJcAxuOej
	 J4xYR0y27WurJz6RzWPPNkBWss6URqBOK7wAS3bhK8CDdnOnELhth/+GH9SqO0A18iJTk
	 SpVxYEl7sK3rppZkfEBkp/jpDrzUpXnFZoMYNwmqERNq6FGlHb+tcvf7fLFZGUxyAaRef
	 big25u5khHHRzTlJKs2hyUYFvLxeak/+qCzWo/qeaJZ2dm3rVDJoY6gpDfOLGwYez/HqL
	 K4ZcyDZlqIiPCg+7pN2qAxaUFcKBz5E44X81/vcuR4UOkzG5Tq5wBrmJLl3A5ETcjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4KMM8yL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C40606A33B
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4KMM8yL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D381F0092B;
	Fri, 11 Dec 2026 09:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979826;
	bh=WvfTGPqNGpuAVbKiS5t3bkr6xl/CCOLKzeGxLjcLcGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4KMM8yLsPTbGYb4XKl2SENCkdckTpVCyUkM4vVy7ijxic/SomgU+K6yZtuQbs4Nx
	 jcjpdfiB+9+zlRMEt/G72CXO51r18YJNdtg4PYi610wChAV8vECKH+j5ChWm1hJDB7
	 Ebu24JeXShVWDIfTCfY3nws9D9D/Dj9ollUUx9Rbu86yq/dXFM+onKcVom1KvPfySi
	 kuwwCKh91Py3u63HJUOGIC8NUT0Bc+qpHjzKR0Lwz6+8vYYmlPbjzMJO+Je0hx2d9x
	 6hqRomB2KWsCsfBV4S9uV+AEl8YoHnT0ASK3Zjr9GfSlqnV/uvgE7v9bYs9f/zXSC4
	 N8tdPmW+WWelQ==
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
Subject: [PATCH v3 06/11] tty: introduce and use tty_close()
Date: Fri, 11 Dec 2026 10:03:26 +0100
Message-ID: <0cf182541fec9ab4d670a0f2e7ae5fc1a3b0f08f.1796975541.git.jirislaby@kernel.org>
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

