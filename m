Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548252;
	b=UqEgnwynv1YI8k5nkr3C0lfKNjWNuQQ1kwW7I4jjjTHqEtj8zDL1ISYwichmTyM1YSzK
	 CDSzhWo3mU7VUTuZ+4UPxCGx6p+vGr7RVtNsejMQDspKBazjLConhZO4yN3kF16MSG640
	 KFYTQiXTyhMF7fmvHKi13yTBRIx1AwwmIT3eQmOGhgFT1CNHAThZ7CAVR8Fu4P/2dzS3f
	 dPdBSDQKGciaJ/qg6I9SpfAOOYFBOjIyTU79/QjpS+Cfathk7XsyrL9mbnElCiFqYHGkN
	 h0P2jLGYn5453irnL95bRhlfFF0REebjRXlYn37s6zuxyn2U9uqwho7ccdX/4nx1AtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mLb/KjFkhKADXz94Efk1jOpS77bzroE63XJ+eo1JZyk=;
	b=RE5px2Nx5+m7SqX0zAm2uULr3AJRCy7SY2VNIV4VgYlMPtIAmJQqdsGRGmzl9QSsYvWy
	 WMe7mZJDRkBfyNemJcCWJ7WSmeu/yJdv1L5SCl5nlOoxy9fy+pHYbcHvIsAZEYya+JziT
	 gbiRPoMW4Sek+UBOCg5R1H1ZLVB00lxBeZOSPtAsHCknHQdMVC26uDD9uG4HASQ4yE7ae
	 qU3RJU+Ll+L/ZXnJ7vR8LwYWgXFtm2cpUYTn/6JPaIKaa6GPFJRju0H6oEhvGexcwYIL5
	 2Sa6uWKkIardW3z6VmpqcoOJiHYfyYTkLmCi7Bmohiqa9homaI+rO01L6NXtR3QCS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/G3Qb7y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A39F606A31F;
	Tue, 29 Dec 2026 12:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/G3Qb7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4601F000DB;
	Tue, 29 Dec 2026 12:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548252;
	bh=mLb/KjFkhKADXz94Efk1jOpS77bzroE63XJ+eo1JZyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/G3Qb7yUBDPVVqofDp6V9hFX7d8TAesT2zzRxSS/34h0UEHO3j4s2XcqDQX+hUeo
	 T9jX3DR27K7MKBREWI40OCK3xLn4Zkfk9n1aIlCOrrXSYaBfMC2Vk+QTo8LF/C4lh9
	 Qbx5NCFloflUu9XgxkL/X5YTtmGub7d6rrjGqmmA5OdqPTRNZdYCmmWM6Kpk24MJMz
	 3W/TYYLp13QBoD4lNL5/FqkNnBzd9yzl4Dpv4GUfJFEBHg1DP9WZU99UBk+979KXWC
	 +FMDsl8QJLUxwQx+IcBjwEkVmGDc/2JgExOSeTc5zVoI9VbTe/HxPyeZcPJmbaZuBo
	 Ze6S8EwDj/Gdw==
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
Subject: [PATCH 1/2] printk: make the braille write path work without CONFIG_PRINTK
Date: Tue, 29 Dec 2026 13:44:01 +0100
Message-ID: <20261229124402.30726-2-kaloz@kernel.org>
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

Without CONFIG_PRINTK the stubs which braille_write() uses for an nbcon
console fail. nbcon_braille_try_acquire() never succeeds, so it would
spin, nbcon_write_context_set_buf() drops the data and
nbcon_enter_unsafe() makes the write callbacks back out.

Nothing gets there yet because nbcon_alloc() fails and register_console()
gives up before the braille registration. Make the stubs succeed in
preparation for registering these consoles. Record the console in the
write context for nbcon_write_context_is_braille().

Fixes: c83e3d291243 ("braille: nbcon: Allow to use a serial console with NBCON API as Braille console")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 include/linux/console.h | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/include/linux/console.h b/include/linux/console.h
index b5f42844f1a4..db69fdec28b3 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -612,6 +612,11 @@ static inline bool console_is_registered(const struct console *con)
 	lockdep_assert_console_list_lock_held();			\
 	hlist_for_each_entry(con, &console_list, node)
 
+static inline bool nbcon_is_braille(struct console *con)
+{
+	return con && (con->flags & CON_BRL);
+}
+
 #ifdef CONFIG_PRINTK
 extern void nbcon_cpu_emergency_enter(void);
 extern void nbcon_cpu_emergency_exit(void);
@@ -630,11 +635,6 @@ extern bool nbcon_braille_try_acquire(struct console *con,
 				      struct nbcon_write_context *wctxt);
 extern void nbcon_braille_release(struct nbcon_write_context *wctxt);
 
-static inline bool nbcon_is_braille(struct console *con)
-{
-	return con && (con->flags & CON_BRL);
-}
-
 /*
  * Check if the given console is currently capable and allowed to print
  * records. Note that this function does not consider the current context,
@@ -690,21 +690,33 @@ static inline void nbcon_cpu_emergency_enter(void) { }
 static inline void nbcon_cpu_emergency_exit(void) { }
 static inline bool nbcon_can_proceed(struct nbcon_write_context *wctxt) { return false; }
 static inline void nbcon_write_context_set_buf(struct nbcon_write_context *wctxt,
-					       char *buf, unsigned int len) { }
-static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt) { return false; }
-static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) { return false; }
+					       char *buf, unsigned int len)
+{
+	wctxt->outbuf = buf;
+	wctxt->len = len;
+}
+
+/* Without printk there is no console ownership to lose. */
+static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt) { return true; }
+static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) { return true; }
 static inline void nbcon_reacquire_nobuf(struct nbcon_write_context *wctxt) { }
 static inline bool nbcon_kdb_try_acquire(struct console *con,
 					 struct nbcon_write_context *wctxt) { return false; }
 static inline void nbcon_kdb_release(struct nbcon_write_context *wctxt) { }
 static inline
-bool nbcon_write_context_is_braille(struct nbcon_write_context *wctxt) { return false; }
+bool nbcon_write_context_is_braille(struct nbcon_write_context *wctxt)
+{
+	return nbcon_is_braille(ACCESS_PRIVATE(wctxt, ctxt).console);
+}
 static inline bool console_is_usable(struct console *con, short flags,
 				     bool use_atomic) { return false; }
 static inline bool nbcon_braille_try_acquire(struct console *con,
-					     struct nbcon_write_context *wctxt) { return false; }
+					     struct nbcon_write_context *wctxt)
+{
+	ACCESS_PRIVATE(wctxt, ctxt).console = con;
+	return true;
+}
 static inline void nbcon_braille_release(struct nbcon_write_context *wctxt) { }
-static inline bool nbcon_is_braille(struct console *con) { return false; }
 #endif
 
 extern int console_set_on_cmdline;
-- 
2.47.3

