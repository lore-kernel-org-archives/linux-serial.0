Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409668;
	b=mdd+ZdvzPQoVSxdGyaQXOJAfpL4ya0XTAQP9Hp7PKUKMHS/fyoLCBMjqLjjousPmCCAS
	 MivGYO8XWE9i/gcMKrL93/IXu0Gy0SxqGfqdErC2XKIFGUOkAbXJQmKmcv9pmloQ6dED7
	 1W/Ti4UJ6pxYH9qkrAJUESPGjhHM88XxwG5h+s5G+J3kPUkvrxf1wQybOFRUeWB87goxR
	 PoTIAX3prl/neHec4RoBdURGLwzlXdk+nCEe407oVxgx32LYbSjoYSpTZDuGQO0LjyfBo
	 Qm1K7Vtpx11wZBDgyeKpynnw6lSk13y3n1qdNxNrGjuccHl2PZfImYs9tmKPKX57sxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w93tHaYK65SVHz3DCAY2clc6dewBq9nJ2jyapTz04uY=;
	b=u5Ufvnrjnv0WtfOpIoWlzh9XBiZ1mdoqocj47CpKvMtE4tg2nqrlDNZ3dEqFNZ1CjDuK
	 nMMb7xGHwk+e9ySa2W9jhWRrwQ9spOE/WQl4Y2R3WRsC/m7ViNRyKDnzw7UrTiu0VHXZV
	 XuUbaiZ4xt9O5A+Gq/6B37uxmC0Xc9Ph67js2pV7wCG3s+ntlWCyTVUDj40UoeQ+jAtr9
	 KaJoaMQAIFcXDym35CX4Q24EzHQhEi834THczvjNAhdvyY88ztQO3R/12GVzYCVyKasL3
	 qUdMQ9eSVbV16aCMaz1dNsiWyN5ZZdt4lozUAji+4InWzgAidgQQghwEALlUoSUoOKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um5ogQZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5883C606A322
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um5ogQZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EF961F0156E;
	Wed, 16 Dec 2026 08:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409667;
	bh=w93tHaYK65SVHz3DCAY2clc6dewBq9nJ2jyapTz04uY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Um5ogQZiz2g6D0TfUCODWA+nOwCidjDlsutApZtLBmP/9/4fmDq8/zbPFdi6/WyhG
	 4FaPNuNAoYhzVJwFrrictFYE/UwSJn6419aZTXoA8+NifqPUmoLeKMZevUcBxglLlr
	 0g5nC/kaH6+Zemq68mXDdpyVdhk8XprEIuCCe8IYkq2IVmIaLjFPEuSWFevmc7r8NX
	 kZwBnKsPnKmwKEKGjslEaPJY8t0Zi4+lXP9gfMEKcEy0HyYLkEUUP6C/KoC9kCrwdC
	 5oR6iGc2yWkY65iQfaYzq86Kb5Cv0yquOrogeNirHW/tPMFW44HZBmnzqvBOIArDGO
	 1z4J+uJkP00CQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	kgdb-bugreport@lists.sourceforge.net
Subject: [PATCH 16/19] serial: kgdboc: use guard()s
Date: Wed, 16 Dec 2026 09:27:18 +0100
Message-ID: <2882bc4a55504846f579b8e36024008920a359b2.1797409533.git.jirislaby@kernel.org>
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

Convert the explicit mutex_lock()/mutex_unlock() pairs on
kgdboc_reset_mutex and config_mutex to guard() and scoped_guard().

In kgdboc_probe(), this lets the function return early when kgdboc is
already configured, so the conditional block and the preinitialized ret
go away.

In exit_kgdboc(), scoped_guard() keeps only cleanup_kgdboc() under
config_mutex. The platform device and driver are still unregistered
without the mutex held, as before.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Jason Wessel <jason.wessel@windriver.com>
Cc: Daniel Thompson <danielt@kernel.org>
Cc: Douglas Anderson <dianders@chromium.org>
---
Cc: kgdb-bugreport@lists.sourceforge.net
---
 drivers/tty/serial/kgdboc.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/kgdboc.c b/drivers/tty/serial/kgdboc.c
index f3fba4ec5a29..6ce65b9ecf82 100644
--- a/drivers/tty/serial/kgdboc.c
+++ b/drivers/tty/serial/kgdboc.c
@@ -109,12 +109,10 @@ static void kgdboc_restore_input_helper(struct work_struct *dummy)
 	 * this work running on different CPUs so they don't try
 	 * to register again already registered handler.
 	 */
-	mutex_lock(&kgdboc_reset_mutex);
+	guard(mutex)(&kgdboc_reset_mutex);
 
 	if (input_register_handler(&kgdboc_reset_handler) == 0)
 		input_unregister_handler(&kgdboc_reset_handler);
-
-	mutex_unlock(&kgdboc_reset_mutex);
 }
 
 static DECLARE_WORK(kgdboc_restore_input_work, kgdboc_restore_input_helper);
@@ -270,17 +268,15 @@ static int configure_kgdboc(void)
 
 static int kgdboc_probe(struct platform_device *pdev)
 {
-	int ret = 0;
+	guard(mutex)(&config_mutex);
+	if (configured == 1)
+		return 0;
 
-	mutex_lock(&config_mutex);
-	if (configured != 1) {
-		ret = configure_kgdboc();
+	int ret = configure_kgdboc();
 
-		/* Convert "no device" to "defer" so we'll keep trying */
-		if (ret == -ENODEV)
-			ret = -EPROBE_DEFER;
-	}
-	mutex_unlock(&config_mutex);
+	/* Convert "no device" to "defer" so we'll keep trying */
+	if (ret == -ENODEV)
+		return -EPROBE_DEFER;
 
 	return ret;
 }
@@ -330,9 +326,8 @@ static int __init init_kgdboc(void)
 
 static void exit_kgdboc(void)
 {
-	mutex_lock(&config_mutex);
-	cleanup_kgdboc();
-	mutex_unlock(&config_mutex);
+	scoped_guard(mutex, &config_mutex)
+		cleanup_kgdboc();
 
 	platform_device_unregister(kgdboc_pdev);
 	platform_driver_unregister(&kgdboc_platform_driver);
@@ -370,7 +365,7 @@ static int param_set_kgdboc_var(const char *kmessage,
 		return -EBUSY;
 	}
 
-	mutex_lock(&config_mutex);
+	guard(mutex)(&config_mutex);
 
 	strscpy(config, kmessage);
 	/* Chop out \n char as a result of echo */
@@ -401,8 +396,6 @@ static int param_set_kgdboc_var(const char *kmessage,
 	if (ret)
 		config[0] = '\0';
 
-	mutex_unlock(&config_mutex);
-
 	return ret;
 }
 
-- 
2.56.1

