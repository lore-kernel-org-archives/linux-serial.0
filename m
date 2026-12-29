Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548255;
	b=0AsnYJHj9p9yGVQmDkYJryocsSjEoDco1cA1nra1yVjId+RJoO61wO1IOC8dPCQ9EwFW
	 IrgoIjiOxiHF2XBD/cnI4jvp11JSBoei163+wekYIxmpDjMOYUMVm+wYL5vR9HmGzyWKg
	 A2dSoEJxqAtcyzYseNlshRkm/LpcT3mDPAxL71t7UiHJVGEHiHNZgLccmHg9/2cY4R4Fo
	 FeKEIyMM0l4Dj6PlET0kfVZs9/ybD2rrNFh4wibod1CutQnp6mGab60+7szy9HrqmmCG8
	 gMSPTdnSeSLPJJ3JiCxJAfTAE4OmfZP6gztkREy99MWB3DhXkoOi/wgWgxlAJ0QWBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=myUedsYglbTgai8i7lSFjdfSQ6q8AyF01ejIyIYJuxg=;
	b=amrAL3qq10iKlxWuMwjDR59koEraYc08mzpA2UbFvxte4gAQa6g+T+wg8Yfg/++kXaJl
	 zx9jFdbilAEP3boaAlA73OMmFNpF0H1ywi3mn9Elibcphvfub+05eCn59YJUBhx8O33qw
	 dts7vN3/2e/QJGmTzdXrNcrkaD3Jx+7gxotlpLdgz5nwQBx2HD/JJxwMuvEFZaquZT8TV
	 4luHdfgKS85c/NWnTorB+l639o2Htg6a7BBBIbQ9ewb9gCYQaCevxzZH57jhwqEQeILfP
	 2LIBPgFI9VMLD8xpsHxUoI+WFh3iyxpl+csqibGYPobMOg79IbKyiXKuCTEUCHK6O6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izunhvea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851E4606A330;
	Tue, 29 Dec 2026 12:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izunhvea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4241F000D9;
	Tue, 29 Dec 2026 12:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548255;
	bh=myUedsYglbTgai8i7lSFjdfSQ6q8AyF01ejIyIYJuxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=izunhvealdWehaYpFmpvQoM8eSIeh6joFJc5+Ik03Kl9M6qRXUhfVOQvW3+k0/bML
	 ABkaVah9P9PwoxEso3lE81Nih0zxTfBFjifR1y2NTfNNDbm/5gpCzsYQRL+Nz8Zjhp
	 E/HpBxytq4CDTGfxGMt2HlGMpCkmzXXJcFfFyENyw/uXkfMB0AyPW/eHEYJytQ2zkB
	 NWH93tJ/fhqo/hQS4uvQnKRVurXN8gQe+Ta8dzLgK9R5raAmhF/Bxuowi1fc684rzm
	 8JEmUKC5FjsVJxNrEXLaeTzrSRe9uMW9X330wJqW8sAD0rTEd118YYoweKvVii1oMD
	 ievJaUL4D4Drg==
From: Imre Kaloz <kaloz@kernel.org>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Esben Haabendal <esben@geanix.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	printk@lists.linux.dev,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] printk: register nbcon consoles without CONFIG_PRINTK
Date: Tue, 29 Dec 2026 13:44:02 +0100
Message-ID: <20261229124402.30726-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229124402.30726-1-kaloz@kernel.org>
References: <20261229124402.30726-1-kaloz@kernel.org>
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

Without CONFIG_PRINTK the nbcon_alloc() stub fails, so register_console()
drops nbcon consoles, serial ones such as i.MX and 8250 included.
/dev/console gives -ENODEV if there is no other console.

Such a console is still needed for its tty and for braille output. Let it
register, and let nbcon_device_try_acquire() succeed because the uart port
lock wrappers spin on it. drm_log now registers as well, but printk never
writes to it.

Before v7.3 a braille console on an nbcon driver then crashes, as it
already does with CONFIG_PRINTK.

Fixes: 70acca67bdd3 ("serial: imx: Switch to nbcon console")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 include/linux/printk.h   | 3 ++-
 kernel/printk/internal.h | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/printk.h b/include/linux/printk.h
index cf461b7261df..11314d0c079f 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -309,9 +309,10 @@ static inline void printk_legacy_allow_panic_sync(void)
 {
 }
 
+/* Without printk there is no nbcon ownership, the port lock is enough. */
 static inline bool nbcon_device_try_acquire(struct console *con)
 {
-	return false;
+	return true;
 }
 
 static inline void nbcon_device_release(struct console *con)
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe..65043f0939d5 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -153,7 +153,8 @@ static inline void defer_console_output(void) { }
 static inline bool is_printk_legacy_deferred(void) { return false; }
 static inline u64 nbcon_seq_read(struct console *con) { return 0; }
 static inline void nbcon_seq_force(struct console *con, u64 seq) { }
-static inline bool nbcon_alloc(struct console *con) { return false; }
+/* Nothing to allocate, but the console still has to register for its tty. */
+static inline bool nbcon_alloc(struct console *con) { return true; }
 static inline void nbcon_free(struct console *con) { }
 static inline enum nbcon_prio nbcon_get_default_prio(void) { return NBCON_PRIO_NONE; }
 static inline void nbcon_atomic_flush_pending(void) { }
-- 
2.47.3

