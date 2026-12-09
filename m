Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810338;
	b=zgwHZd4t9JgfmENZpeWrpO7nIn43WkzUQozEs+ajaZ6lcz/Edp/Q2Gkt+gv+0llgmH3i
	 Q3TBB04TlY1NvkRKlXL8e9xqLDcm5TdIIeP8Lvscf9OK21OMBdRXXPOyFvh0UkK6ZBsBx
	 6u3muiaaVyUBpwukpuZfWuwxm+FAH++1+Ww6j2t9Ckwk8ZTqdd1dx45tpnf6zyFlY9KMv
	 5e2n5AmtpjRsbhVbVs5+UORsT4xmg812NXR8R3ysou8XwnOIeUl+UMEUaRNX2vAM9W/f2
	 xsr7Xa6cBMI5bAqdalDuHzigoYMKNw5AoJMxuuz4PVC0rVnxNl4OveM62FpmGv1TCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4h8DtNQYeux707257S7WTpN1/qD5TBYxMXqN9+J+Jq8=;
	b=Hgj6T4BlwRjwokHMnlFmaTwFtR+PIQMq8wifdvyE6vRX+xcqtliKPPL5aNkQohHyLiQG
	 7gJ95o+qYDujkUqXYMjOKycFdTG6Y3p6/OLVdr1i7xahMJyg4FnGdbLvmvWJCX5i5WYc0
	 HDi8qUrCIkDz4hT1tqbudOBoqu+9esfzGreUREal8soEtrAl38KUdVX7cK6Wy9r+caqaM
	 t6Kq+klJayzJIZYNoSOfis6d6w0sUNAWtETxKjRecO8hVg1BJi4goIQ9zPc4jbUJFbmDm
	 2dOuJtmrnzwHBChN2LMnRJbZ8g8VWkk3TSBtrAiJFSO4cEc7sDlDLIDbD9sjbFyy4JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUYjBKpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9CB606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUYjBKpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B541F00A06;
	Wed,  9 Dec 2026 09:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810338;
	bh=4h8DtNQYeux707257S7WTpN1/qD5TBYxMXqN9+J+Jq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUYjBKpqapBsSj1IzGvgGqDFwEHIhnsmAfpri+Kj4bZTDfuAAWau6arZZZuYXXPkr
	 O7czWPzlufxPbeLf1GpVR0o9cVERnHz4zW69QljKKcTcgzZhXOjQdonCqOQ8wLYxgm
	 mQDTCQnXt2ZS5n2aIwXa9f9P16fwqz79X8CAfaTEuVtzFqxDCZzm1de3a5TkzNFOTO
	 L+AitPVATF2C7vrhK3qpdwzaam039XmMntm/OdZb38y00brv/L39lGeR+CGWSq/RN0
	 PsQ/0uAloioWaqD1NbhgzbkPo9HvUYYibopEnnYEk2qgoPVQHWrkXuDpX0QfPb98gv
	 rZZgal9hnXNdQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 08/10] tty: introduce tty_lock() & co. without a reference, add a guard
Date: Wed,  9 Dec 2026 10:58:37 +0100
Message-ID: <75614c53bba6543a2a9633f4a769b90a940d0b5c.1796810085.git.jirislaby@kernel.org>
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

