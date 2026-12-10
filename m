Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890866;
	b=Z0zKlqrsMt8IDqIswoCRyfm13n0ncRmjTEQZ1oQFkO53vPKEWT/vubPLMdSS5oGhoJPi
	 qucVx/gyGK2GYd3588pDEBK4q6IBGokngi5anqSptp319r8//n/LRhFtcIYjUEDDFkf5v
	 lx7j0IcaY6FeQq99vwhrA1sr2squK26IMsf5lTLtX4bkFtAgP1r65H3oF+1XTlaahNl65
	 X7W97vJIBgMyt/saTXENhyjc0pMNKfhDUndOlelN8upCWncExkqjPVEPzQGXaXhQ12YGd
	 VDHmiFqpqPVsho5TjhrqqmFxg6InA1FId6TRY4/8Kgkdz9Iio8y7R1h9D+6tjmwCEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b8XodC0kVhcfgl90HCsD7ABk4NZa16b6JGQ1MyUuEkw=;
	b=ovmJWlqZWNiIPPfSSYx6fm3JX/UjCsKz+lMrcd3QmzgWh8Ot+mjuY5Uyf+36pBqZPhDd
	 d2q7l8983nJkBzkzuoOuRzH5TS0YnsCaKVSzqaksI9F4+c0CElFsKtzne9z+HL0QgJWEY
	 YoCBYFP/4PDgDuh2l/FCCVxRIee/8FkTaKcJSLHJjc2CO7bXZxjhSO3e89CDHxsuIQ7fC
	 QAFSQjl5FLw+8dGrJsrijeuzI1rLoB0cuhbr14evAKrpPB1VnSLnQQC9EH8yLw2MRF7Wc
	 SHvjeOje/AODgx7uA9p897HFQEtD1IFtCq0sI696lDKE1bGbfRqwWkKCI7l/zmZy2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeBhL93+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50FA606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeBhL93+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA90A1F00A06;
	Thu, 10 Dec 2026 08:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890866;
	bh=b8XodC0kVhcfgl90HCsD7ABk4NZa16b6JGQ1MyUuEkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VeBhL93+DGxRa72k0E2r4spSSUPUygf1arngTUmUmr/KxPOe0CpTj05sdkeTCd+68
	 6mY2HJlDBBubvc2hWX+2piuv/bGAi1Mc3vaUed0jDrIcO0OBMQPE+tkRdnyVR6ayjl
	 bUeG79RZcJvP2UKoW0ZdwuRH1DNQ6560YDFUELcUOlT2kaPCXvRFVIh8fqCLpt3KFj
	 /NpZotghuuaJendm8rBC9GqmkkEtwYosSqS9HaCGrAcmpn3XaDxbGWkQsfzD/IXsmj
	 GL+4HVHI/3AiRp+Co/bWDuof7zseT5xil5PcwOuFCtMh6v9MRqmVaXq4xcUtVk5tka
	 HpiE27zUM3kyg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v2 11/11] tty: make tty_lock_ref() & co. private, drop tty_lock_interruptible_ref()
Date: Thu, 10 Dec 2026 09:20:44 +0100
Message-ID: <2ae6648667a7f6123ef6b6aedaa1d2d5b195e5de.1796890694.git.jirislaby@kernel.org>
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

After the previous patches, tty_lock_ref() and tty_unlock_ref() are used
only by the tty core: tty_lock_ref() by tty_init_dev(), tty_release(),
tty_lock_slave() and __tty_hangup(); tty_unlock_ref() by these,
tty_unlock_slave(), the open paths (tty_open(), ptmx_open()) and
tty_kopen_finish(). Kernel users of ttys open and close them using
tty_kopen_finish() and tty_close(), respectively, and other users were
converted to tty_lock().

So unexport both. With no exports left in tty_mutex.c, drop its
<linux/export.h> include too. And move the declarations of
tty_lock_ref(), tty_unlock_ref(), tty_lock_slave(), tty_unlock_slave()
and tty_set_lock_subclass() from the public include/linux/tty.h to the
private drivers/tty/tty.h. These are all used by tty_io.c, tty_mutex.c
and pty.c only.

tty_lock_interruptible_ref() is now unused -- tty_open_by_driver() uses
tty_lock_interruptible(). Drop it.

tty_lock() & co. and the tty_lock guard already live in
drivers/tty/tty.h, so nothing tty-lock related remains in
include/linux/tty.h after this.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty.h       |  6 ++++++
 drivers/tty/tty_mutex.c | 14 --------------
 include/linux/tty.h     |  9 ---------
 3 files changed, 6 insertions(+), 23 deletions(-)

diff --git a/drivers/tty/tty.h b/drivers/tty/tty.h
index 5caa9cfd231a..d31e3692c5d7 100644
--- a/drivers/tty/tty.h
+++ b/drivers/tty/tty.h
@@ -60,6 +60,12 @@ static inline void tty_unlock(struct tty_struct *tty)
 DEFINE_LOCK_GUARD_1(tty_lock, struct tty_struct, tty_lock(_T->lock),
 		    tty_unlock(_T->lock));
 
+void tty_lock_ref(struct tty_struct *tty);
+void tty_unlock_ref(struct tty_struct *tty);
+void tty_lock_slave(struct tty_struct *tty);
+void tty_unlock_slave(struct tty_struct *tty);
+void tty_set_lock_subclass(struct tty_struct *tty);
+
 /* Values for tty->flow_change */
 enum tty_flow_change {
 	TTY_FLOW_NO_CHANGE,
diff --git a/drivers/tty/tty_mutex.c b/drivers/tty/tty_mutex.c
index a71626f1a012..b90d70ab729f 100644
--- a/drivers/tty/tty_mutex.c
+++ b/drivers/tty/tty_mutex.c
@@ -1,6 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/tty.h>
-#include <linux/export.h>
 #include "tty.h"
 
 /* Legacy tty mutex glue */
@@ -20,18 +19,6 @@ void tty_lock_ref(struct tty_struct *tty)
 	tty_kref_get(tty);
 	tty_lock(tty);
 }
-EXPORT_SYMBOL(tty_lock_ref);
-
-int tty_lock_interruptible_ref(struct tty_struct *tty)
-{
-	int ret;
-
-	tty_kref_get(tty);
-	ret = tty_lock_interruptible(tty);
-	if (ret)
-		tty_kref_put(tty);
-	return ret;
-}
 
 /**
  * tty_unlock_ref - unlock a tty and drop a reference to it
@@ -45,7 +32,6 @@ void tty_unlock_ref(struct tty_struct *tty)
 	tty_unlock(tty);
 	tty_kref_put(tty);
 }
-EXPORT_SYMBOL(tty_unlock_ref);
 
 void tty_lock_slave(struct tty_struct *tty)
 {
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 43e5a76aaa3c..62b835959f91 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -507,13 +507,4 @@ int vt_ioctl(struct tty_struct *tty, unsigned int cmd, unsigned long arg);
 long vt_compat_ioctl(struct tty_struct *tty, unsigned int cmd,
 		unsigned long arg);
 
-/* tty_mutex.c */
-/* functions for preparation of BKL removal */
-void tty_lock_ref(struct tty_struct *tty);
-int  tty_lock_interruptible_ref(struct tty_struct *tty);
-void tty_unlock_ref(struct tty_struct *tty);
-void tty_lock_slave(struct tty_struct *tty);
-void tty_unlock_slave(struct tty_struct *tty);
-void tty_set_lock_subclass(struct tty_struct *tty);
-
 #endif
-- 
2.56.1

