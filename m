Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979831;
	b=CIA6v2LsluUDzqyaLD6aMOlJDLDySYTiJJXJEIkYs+nt1cNEfK8rXbNDhQWEBotjLyY6
	 htB0cWEC98nDtFGeBq77jXCuIua5/4DqRtF22qYdGDP5NZucY3sZw6p+B6FAW5rCdk8jg
	 3RwE7ZZTS0UB05J6ZF80FIUMB++fbPEgiXUTOiaE0StxpLWVg4zEMUUQhoM2PcsZkS9J1
	 CqSDvWtvkf4IgEUiRv2VpW31QTRn0p4SiAeLqPE5U+areyECDwW2/JSyR+X+QKFP2H9s3
	 mUe+1bfrfLnUZu2GQrPZUN+YVugjei23YMkjLLwKQYpKYrXTE2qkCZZd99p+bFPXA9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4h8DtNQYeux707257S7WTpN1/qD5TBYxMXqN9+J+Jq8=;
	b=OSiy8eEnjQKhDGTkkVjRgoeOP2fiuJj1+bBlfPpbxIM3neQu4KGwG+YNuMcG34Wo6hxI
	 PxEBEFVJU4lQwTwqg6iRyTZXoN304WRkecn/2siAkQ1LKFVPF6aPGKo8RuErAwyMfguB9
	 a3dcCplFboukfNAKfdSli67GD7nP68DoXr0Td2uBpkY60Kg70SdRe6f8E+lRbbNAoV/w1
	 wxFb6w/aRRs5bXH3Lefdqle9UyEeGn0iGl06DLwlegK3R1mevMKja65JKcjBriuHjxlY2
	 KC79/DdcIFjHhmaminAnNtF4swSfCjx9yaQAKkm/ujYv+ngzZyiN227nqOA8EQMzoyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxN3Ekrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AC6606A695
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HxN3Ekrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685B71F00A06;
	Fri, 11 Dec 2026 09:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979831;
	bh=4h8DtNQYeux707257S7WTpN1/qD5TBYxMXqN9+J+Jq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HxN3EkrdTi4Zxge/FHG5Vt/dcXk+TgQlV8wspovVG4GVhcCBYOYcOs9ZvdygWRkeV
	 BR4hK5sR3QO4JA4Y9uEDc25g0wXusjI3MoTfPDxyToCUwgjWWrY1ynulUWozFn3REX
	 4xanqihV3qxceWFwzy68hWk6XCGZr9A1USs5wP9nju7QauarkjiBr4hl+pyWPEMLKL
	 09Zi6S+pplAGLS5w6pulcCIBVI4Zj0adHrvUp1h1iklrfc8rt3lt7t0KjpH/plcZNE
	 N8QEk6PL8xVEwlof8Y4g0kwGZB6SoOpXlK0tFKckBXgDVTUHER+wrSEMiXjDm0h1KE
	 T/BzX1640CTIA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v3 09/11] tty: introduce tty_lock() & co. without a reference, add a guard
Date: Fri, 11 Dec 2026 10:03:29 +0100
Message-ID: <f1c40a281381e4efacae07d8dc06aea0247ecef4.1796975541.git.jirislaby@kernel.org>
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

tty_lock_ref() takes tty::legacy_mutex and also takes a reference to the
tty. But that reference is not needed for most of the users. Their tty
is stable for the whole locked section anyway -- they operate on an open
file (and file->private_data holds the tty), they hold a reference
obtained earlier (e.g. by get_current_tty()), or they are called from a
context that is guaranteed to be done before the tty is freed. Taking
and dropping the reference is only a pointless atomic operation in those
cases, and more importantly, it obscures which paths really need it: the
open path (tty_init_dev() returns a freshly allocated tty locked), the
release path (tty_release() and tty_lock_slave()) and the asynchronous
hangup (see the next patch for both).

So introduce tty_lock(), tty_lock_interruptible() and tty_unlock() which
only lock/unlock the mutex. Implement the _ref variants on top of them
and document tty_lock_ref() and tty_unlock_ref() while at it.

Also define a tty_lock guard, so that the users can be converted to
guard()/scoped_guard() easily.

All the users are in the tty core, so put the new helpers into the
private drivers/tty/tty.h.

The users are converted in the next patch.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty.h       | 20 ++++++++++++++++++++
 drivers/tty/tty_mutex.c | 25 +++++++++++++++++++------
 2 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/tty.h b/drivers/tty/tty.h
index 93cf5ef1e857..5caa9cfd231a 100644
--- a/drivers/tty/tty.h
+++ b/drivers/tty/tty.h
@@ -6,6 +6,8 @@
 #ifndef _TTY_INTERNAL_H
 #define _TTY_INTERNAL_H
 
+#include <linux/cleanup.h>
+
 #define tty_msg(fn, tty, f, ...) \
 	fn("%s %s: " f, tty_driver_name(tty), tty_name(tty), ##__VA_ARGS__)
 
@@ -40,6 +42,24 @@ enum {
 	TTY_LOCK_SLAVE,
 };
 
+static inline void tty_lock(struct tty_struct *tty)
+{
+	mutex_lock(&tty->legacy_mutex);
+}
+
+static inline int __must_check tty_lock_interruptible(struct tty_struct *tty)
+{
+	return mutex_lock_interruptible(&tty->legacy_mutex);
+}
+
+static inline void tty_unlock(struct tty_struct *tty)
+{
+	mutex_unlock(&tty->legacy_mutex);
+}
+
+DEFINE_LOCK_GUARD_1(tty_lock, struct tty_struct, tty_lock(_T->lock),
+		    tty_unlock(_T->lock));
+
 /* Values for tty->flow_change */
 enum tty_flow_change {
 	TTY_FLOW_NO_CHANGE,
diff --git a/drivers/tty/tty_mutex.c b/drivers/tty/tty_mutex.c
index 1379fa7565a1..a71626f1a012 100644
--- a/drivers/tty/tty_mutex.c
+++ b/drivers/tty/tty_mutex.c
@@ -5,14 +5,20 @@
 
 /* Legacy tty mutex glue */
 
-/*
- * Getting the big tty mutex.
+/**
+ * tty_lock_ref - lock a tty and take a reference to it
+ * @tty: tty to lock
+ *
+ * Takes a reference to @tty and locks it. To be used only where nothing else
+ * guarantees @tty stays alive while locked. I.e. by the open and release
+ * paths and by the tty hangup. Everyone else should use tty_lock().
+ *
+ * Paired with tty_unlock_ref().
  */
-
 void tty_lock_ref(struct tty_struct *tty)
 {
 	tty_kref_get(tty);
-	mutex_lock(&tty->legacy_mutex);
+	tty_lock(tty);
 }
 EXPORT_SYMBOL(tty_lock_ref);
 
@@ -21,15 +27,22 @@ int tty_lock_interruptible_ref(struct tty_struct *tty)
 	int ret;
 
 	tty_kref_get(tty);
-	ret = mutex_lock_interruptible(&tty->legacy_mutex);
+	ret = tty_lock_interruptible(tty);
 	if (ret)
 		tty_kref_put(tty);
 	return ret;
 }
 
+/**
+ * tty_unlock_ref - unlock a tty and drop a reference to it
+ * @tty: tty to unlock
+ *
+ * Counterpart of tty_lock_ref(). Also used to unlock ttys returned locked from
+ * tty_init_dev().
+ */
 void tty_unlock_ref(struct tty_struct *tty)
 {
-	mutex_unlock(&tty->legacy_mutex);
+	tty_unlock(tty);
 	tty_kref_put(tty);
 }
 EXPORT_SYMBOL(tty_unlock_ref);
-- 
2.56.1

