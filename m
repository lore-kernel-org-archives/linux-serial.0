Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810340;
	b=SifshO+hLEnVclpqkePFaKLdjnHpYLm35KSgowwa17Gz5eJlwk2Ba0RU2+YzCo+1Tawv
	 dszCTJugPhlpzi8Uw4WuSaXlN2nnk40nd05xyS59hzIPJBxkxJb8ZsPH7bet2+MHSGK5Z
	 swnL2mzpkeXByknmrUJcRsBVcuWRBoN+BCHpr8YZvop/gq4ao7t5fuj2+4kWc9wzj0vL8
	 /QBNvyX8MA2declBHhDnWjYA8ZDlxQ4QJV8G1F+cB+efXH4GaSWVo8XI9Gto0sAC1mqg7
	 qX4Kswr32gKtsElrlc+Zrp7g5cF+Qt9UaHQFm6x5nJ4EfG6HW9uEu54UbNvz9DIklkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b8XodC0kVhcfgl90HCsD7ABk4NZa16b6JGQ1MyUuEkw=;
	b=VcK7OFarow/6GQCFewZWBqLziZE8BjvQDaRYBS3Lly/pcvCa+tlmzjjfl1WokNMSYbih
	 gad04sW7Q4uXPxRb0W0jFrkI06yX3S8yJA89bJ1oDM+VteMABLRB93rLx3sPXWbEynb4z
	 NZGAp55vtqd84R8/IPH8GZMeT4PcV2QcWnJMWezQErU+0Ru39Z6R3QWgBBjaVz7unMHY0
	 fKFqRbTrj2PibsZACx9gxLx2aYXx8ljELtZdMrJqi7IVv2VP5eee1kDWWzUjDmb6fvJnG
	 epi7v8dO9YYnFiS2k4AFJY1rhruFeJUkLo3v2dOEF8I2wIb7wXdXFmqQh2klUsRUT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwZ7rOwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE30606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwZ7rOwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF661F0092B;
	Wed,  9 Dec 2026 09:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810340;
	bh=b8XodC0kVhcfgl90HCsD7ABk4NZa16b6JGQ1MyUuEkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mwZ7rOwcR43H/qN4WZojyK7t0H/7N7EyUJc0yPaa6lzqorWraGFj3GLMntcqp+DHa
	 qydVTEGdE1ykNRZ3G6X9LYpStIfkMCaAzPM56H4W/XkdGOlgQkAHYlVScgLNCSTRNA
	 /2Bqglo549UTrbPlVxfsJqwSspVaLGowjR4tjM5MRExgNpD9CLrJIcl+z3P0x97cM1
	 bRqkYk8y3c8OcxdEK+OmWOj5R+Jt69C+mQiL96gqpoKT4irXaMrTT+Gh7w5awrc0dd
	 lwh75emKULML6shLeNGsEzZBKEUZiQNu8Nbq0oPGJcJ0CrVDmVD1lf90BxKzkW9HqU
	 4JuGHqKCYYheA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 10/10] tty: make tty_lock_ref() & co. private, drop tty_lock_interruptible_ref()
Date: Wed,  9 Dec 2026 10:58:39 +0100
Message-ID: <a760709671a1ec96fefb7364de57d943a6905903.1796810085.git.jirislaby@kernel.org>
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

