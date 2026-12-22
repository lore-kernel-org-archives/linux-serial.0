Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797940751;
	b=lQlUZNgi9MlRdXMK/0+dZ5pmFO+1T2MJggaebXoT7HQq/llzzDpZeinTx9opXBRMU5wQ
	 knzEG0+v11N68XzB/mj2cpME0EudSjh9Sk1dufmsD0gfjF1oePuzQxVtJqmvlTrAxlhzC
	 Zs0gaV6biBLyor7eiVc+ESOOfinAuoZXnM9Sncg/DoAi8GWqCf3fmBi03tEmldRBD1U+/
	 A7nqdxu5RBJtqaixUx/9dnByPqEoz1wsNgfYD+36gur0GfEzQAQC7puuCZzq8rQa67btb
	 X8d+67Xd5c19dBnXlbMGWHEbFgyGxT20AwYcKA4wJQ5NUbcqSIebmgbI7rM6Q00o28w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940751;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qyH9VqVHmu3nPPhQa+v530Bw+kOx42V2QDmyQu5PDr0=;
	b=1EqD87biwnBmg0CMWI4+J4McTet9LXiTKf53zJ+nxEDB/9SYlEB4h4WGfte22EbNdTDJ
	 N/2BW6SCHvC5kArWuLDbp6joVbWUrWDEMEzmMDDeLVfoGXhZkUVMzBE1AeXC3Z7mAUtW/
	 DqS7pWv+eyH/uruBk6XkAdhKISHdDxHmtDua8wyoQejZlXmirQXlgA67Y8nCcBul28e0Q
	 YMBtK5WJjuvBaJOoTiBnyRSIedTFzmgrtDAsxblmWQHUnHPOtCw/ZAZbKGez+AWS92s9o
	 X4nK9Ldyu51TcqvnnKcCo7f3iEur6r8BXAMR7aAPZaXKwDgitm3sJdwm4tt4GkIRt3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GbjDtTB/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB99606A31A;
	Tue, 22 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbjDtTB/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797940751;
	b=EUyjhLXLWeBrNUumZMwP5a+d/67KdOvEbLrs0AvTDQyDewNxIgLzvrpHDKmCvsgkf5VJ
	 41QhHwF5odzijcyngpplhjTraG1boq3Pc3G/U7+PO4adA4Yd4QFZP/ZNBnXisNCfzUbj9
	 wbpl59OfAKw7Ip6zPhPvSwwXxtaUHYXLuR3VU+7D0KL2O+p7kXGSkdz+KvVGxrk0A1l/c
	 bm/Bx+68AlOLeigf/n17hGER8cKYSnPg5MofQIkDHEPhggX8cXnzffmvVHnZtAZEc9usC
	 yZ8WP9rv2aOfWqu49WEsWOMac3hkXBgTjmitvpZwZ5bv8s82sqF1Rl92CNwiNOjrS0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797940751;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qyH9VqVHmu3nPPhQa+v530Bw+kOx42V2QDmyQu5PDr0=;
	b=HpxbWPXzI/InMdfN7r0IZ6uyNlNxDx6zmvESwmYgkpxc64sj9OaZ5iC7kBsr5NRal2R7
	 DxbSecQ4cVAIK1E8OqabBfzlAluHyNzzsc3GNoWNjrecX7O53ibRZkydaZwz/E2SlbH9G
	 aBQYO9dO+He7rb6nEBT2q0Muqi0vM3coif5iCCnh8zd5ITTmxNnjQT0+qma7vxHpN68AL
	 VXeE4/Zpc+tM1HTUlBoYeeaw6bSlcgQTx32318KjuEf2MX5dSL+3Nf7ClQjwfIQCOoQXp
	 pYTWnrCNNUcJId99xCPRQ0hYE/jHCGymtq1skQ8MFJ1sjxSQ8y+IdR30ygQeyHmiqqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FEAE1F000D9;
	Tue, 22 Dec 2026 11:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940751;
	bh=qyH9VqVHmu3nPPhQa+v530Bw+kOx42V2QDmyQu5PDr0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=GbjDtTB/MJWbiC3po2Isp0LE4IfBJW5NZGl1N7c4bGpu/1ylFkWWVq7Zvg8ieaI8f
	 RrLm21kiC2cwUnula6uceFt9P9v6Waj+nEclG354ieJlpqGWrUHan1keZ2Uk0sTZWy
	 U7GiG4QxXOi1TL9BYQPBII05fCUfZ1Ubhb3gGpzKV3iKYugClUWWMfIH1f0bdRz8KR
	 iSWRXO7dSihoMr6xM2kP0EFBpaj2QIXEyf7zYY3j1hVql35epVxisO/BQ27qrxfL63
	 Ebw6bPkUyuCl+4pfOoUwied8dyRjTAmA0q49yBt2PCYi+gTsN6yPdUuSRqPklZpMG4
	 ikItuA4NRGuZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 943CA56760;
	Tue, 22 Dec 2026 11:59:09 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] tty: n_gsm: serialize ioctl configuration paths with
 gsm->mutex
Date: Tue, 22 Dec 2026 19:59:08 +0800
Message-ID: <20261222115908.2620-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797940748; l=7994;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=+JqFrBgQE+/34gRXMujTA1qFSXlLptMuoWay0yVGUC0=;
 b=glxKivMnRZe/aoJg11zj9349W+gUkYRMkFBzmFS2p2qawmqGzDCv8ppc/NBEr2BEhfUPIkIUc
 RhvklKti6KVBQB133coN+/hZJJiTBVRl4ZzMdWQwfVq5ODBKVuyABQX
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Commit 3c4f8333b582 ("tty: n_gsm: fix the UAF caused by race condition
in gsm_cleanup_mux") established gsm->mutex to serialize DLCI lifecycle
operations in gsm_cleanup_mux() and gsmtty_install().  However, the line
discipline ioctl paths in gsmld_ioctl() were left unsynchronized:

- GSMIOC_GETCONF_DLCI and GSMIOC_SETCONF_DLCI look up or allocate
  gsm->dlci[addr] and access it in gsm_dlci_copy_config_values() and
  gsm_dlci_config() without holding gsm->mutex.  Concurrent mux cleanup
  via GSMIOC_SETCONF or GSMIOC_SETCONF_EXT (GSM_FL_RESTART) can release
  and free the DLCI while gsm_dlci_config() is sleeping in
  wait_event_interruptible() or updating DLCI fields, leading to a
  slab-use-after-free.  Concurrent lookups on an unallocated channel can
  also race in gsm_dlci_alloc() and leak a DLCI object.

- gsm_config() and gsm_config_ext() only lock gsm->mutex inside
  gsm_cleanup_mux(), leaving mux field updates, gsm_activate_mux(), and
  gsm_dlci_begin_open(gsm->dlci[0]) unprotected against concurrent
  reconfiguration or cleanup.

- When gsm_cleanup_mux() releases a non-zero DLCI that still has an open
  virtual tty reference, gsm->dlci[i] remained populated until the last
  reference was dropped later in gsm_dlci_free() without gsm->mutex,
  allowing subsequent lookups or cleanups to observe a dying DLCI.

Factor gsm_cleanup_mux() into __gsm_cleanup_mux() (requiring gsm->mutex),
serialize gsm_config(), gsm_config_ext(), and the configuration ioctls in
gsmld_ioctl() with gsm->mutex (never held across copy_from_user() or
copy_to_user()), and detach non-zero gsm->dlci[i] slots under gsm->mutex
before releasing them.

Fixes: 4ca589661d96 ("tty: n_gsm: add ioctl for DLC specific parameter configuration")
Fixes: a031c77dfce4 ("tty: n_gsm: add restart flag to DLC specific ioctl config")
Fixes: e112ec4202b1 ("tty: n_gsm: add restart flag to extended ioctl config")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/tty/n_gsm.c | 77 ++++++++++++++++++++++++++++++---------------
 1 file changed, 52 insertions(+), 25 deletions(-)

diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index e55779f..06b0a9d 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -2693,7 +2693,8 @@ static void gsm_dlci_free(struct tty_port *port)
 	struct gsm_dlci *dlci = container_of(port, struct gsm_dlci, port);
 
 	timer_shutdown_sync(&dlci->t1);
-	dlci->gsm->dlci[dlci->addr] = NULL;
+	if (dlci->addr == 0)
+		dlci->gsm->dlci[0] = NULL;
 	kfifo_free(&dlci->fifo);
 	while ((dlci->skb = skb_dequeue(&dlci->skb_list)))
 		dev_kfree_skb(dlci->skb);
@@ -3115,23 +3116,26 @@ static void gsm_error(struct gsm_mux *gsm)
 }
 
 /**
- *	gsm_cleanup_mux		-	generic GSM protocol cleanup
+ *	__gsm_cleanup_mux	-	generic GSM protocol cleanup
  *	@gsm: our mux
  *	@disc: disconnect link?
  *
  *	Clean up the bits of the mux which are the same for all framing
  *	protocols. Remove the mux from the mux table, stop all the timers
  *	and then shut down each device hanging up the channels as we go.
+ *
+ *	Caller must hold @gsm->mutex.
  */
 
-static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
+static void __gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 {
 	int i;
 	struct gsm_dlci *dlci;
 	struct gsm_msg *txq, *ntxq;
 
+	lockdep_assert_held(&gsm->mutex);
+
 	gsm->dead = true;
-	mutex_lock(&gsm->mutex);
 
 	dlci = gsm->dlci[0];
 	if (dlci) {
@@ -3155,10 +3159,14 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 		gsm_unregister_devices(gsm_tty_driver, gsm->num);
 		gsm->has_devices = false;
 	}
-	for (i = NUM_DLCI - 1; i >= 0; i--)
-		if (gsm->dlci[i])
-			gsm_dlci_release(gsm->dlci[i]);
-	mutex_unlock(&gsm->mutex);
+	for (i = NUM_DLCI - 1; i >= 0; i--) {
+		if (gsm->dlci[i]) {
+			dlci = gsm->dlci[i];
+			if (i > 0)
+				gsm->dlci[i] = NULL;
+			gsm_dlci_release(dlci);
+		}
+	}
 	/* Now wipe the queues */
 	tty_ldisc_flush(gsm->tty);
 
@@ -3171,6 +3179,12 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 	INIT_LIST_HEAD(&gsm->tx_data_list);
 }
 
+static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
+{
+	guard(mutex)(&gsm->mutex);
+	__gsm_cleanup_mux(gsm, disc);
+}
+
 /**
  *	gsm_activate_mux	-	generic GSM setup
  *	@gsm: our mux
@@ -3387,6 +3401,7 @@ static int gsm_config(struct gsm_mux *gsm, struct gsm_config *c)
 	/*
 	 * See what is needed for reconfiguration
 	 */
+	guard(mutex)(&gsm->mutex);
 
 	/* Timing fields */
 	if (c->t1 != 0 && c->t1 != gsm->t1)
@@ -3411,7 +3426,7 @@ static int gsm_config(struct gsm_mux *gsm, struct gsm_config *c)
 	 * and closing or cleaning up is not necessary.
 	 */
 	if (need_close || need_restart)
-		gsm_cleanup_mux(gsm, true);
+		__gsm_cleanup_mux(gsm, true);
 
 	gsm->initiator = c->initiator;
 	gsm->mru = c->mru;
@@ -3475,13 +3490,15 @@ static int gsm_config_ext(struct gsm_mux *gsm, struct gsm_config_ext *ce)
 	if (ce->flags & GSM_FL_RESTART)
 		need_restart = true;
 
+	guard(mutex)(&gsm->mutex);
+
 	/*
 	 * Close down what is needed, restart and initiate the new
 	 * configuration. On the first time there is no DLCI[0]
 	 * and closing or cleaning up is not necessary.
 	 */
 	if (need_restart)
-		gsm_cleanup_mux(gsm, true);
+		__gsm_cleanup_mux(gsm, true);
 
 	/*
 	 * Setup the new configuration values
@@ -3832,10 +3849,12 @@ static int gsmld_ioctl(struct tty_struct *tty, unsigned int cmd,
 	struct gsm_mux *gsm = tty->disc_data;
 	unsigned int base, addr;
 	struct gsm_dlci *dlci;
+	int ret;
 
 	switch (cmd) {
 	case GSMIOC_GETCONF:
-		gsm_copy_config_values(gsm, &c);
+		scoped_guard(mutex, &gsm->mutex)
+			gsm_copy_config_values(gsm, &c);
 		if (copy_to_user((void __user *)arg, &c, sizeof(c)))
 			return -EFAULT;
 		return 0;
@@ -3847,7 +3866,8 @@ static int gsmld_ioctl(struct tty_struct *tty, unsigned int cmd,
 		base = mux_num_to_base(gsm);
 		return put_user(base + 1, (__u32 __user *)arg);
 	case GSMIOC_GETCONF_EXT:
-		gsm_copy_config_ext_values(gsm, &ce);
+		scoped_guard(mutex, &gsm->mutex)
+			gsm_copy_config_ext_values(gsm, &ce);
 		if (copy_to_user((void __user *)arg, &ce, sizeof(ce)))
 			return -EFAULT;
 		return 0;
@@ -3861,13 +3881,15 @@ static int gsmld_ioctl(struct tty_struct *tty, unsigned int cmd,
 		if (dc.channel == 0 || dc.channel >= NUM_DLCI)
 			return -EINVAL;
 		addr = array_index_nospec(dc.channel, NUM_DLCI);
-		dlci = gsm->dlci[addr];
-		if (!dlci) {
-			dlci = gsm_dlci_alloc(gsm, addr);
-			if (!dlci)
-				return -ENOMEM;
+		scoped_guard(mutex, &gsm->mutex) {
+			dlci = gsm->dlci[addr];
+			if (!dlci) {
+				dlci = gsm_dlci_alloc(gsm, addr);
+				if (!dlci)
+					return -ENOMEM;
+			}
+			gsm_dlci_copy_config_values(dlci, &dc);
 		}
-		gsm_dlci_copy_config_values(dlci, &dc);
 		if (copy_to_user((void __user *)arg, &dc, sizeof(dc)))
 			return -EFAULT;
 		return 0;
@@ -3877,13 +3899,16 @@ static int gsmld_ioctl(struct tty_struct *tty, unsigned int cmd,
 		if (dc.channel == 0 || dc.channel >= NUM_DLCI)
 			return -EINVAL;
 		addr = array_index_nospec(dc.channel, NUM_DLCI);
-		dlci = gsm->dlci[addr];
-		if (!dlci) {
-			dlci = gsm_dlci_alloc(gsm, addr);
-			if (!dlci)
-				return -ENOMEM;
+		scoped_guard(mutex, &gsm->mutex) {
+			dlci = gsm->dlci[addr];
+			if (!dlci) {
+				dlci = gsm_dlci_alloc(gsm, addr);
+				if (!dlci)
+					return -ENOMEM;
+			}
+			ret = gsm_dlci_config(dlci, &dc, 0);
 		}
-		return gsm_dlci_config(dlci, &dc, 0);
+		return ret;
 	default:
 		return n_tty_ioctl_helper(tty, cmd, arg);
 	}
@@ -4307,8 +4332,10 @@ static int gsmtty_install(struct tty_driver *driver, struct tty_struct *tty)
 	}
 	ret = tty_port_install(&dlci->port, driver, tty);
 	if (ret) {
-		if (alloc)
+		if (alloc) {
+			gsm->dlci[line] = NULL;
 			dlci_put(dlci);
+		}
 		mutex_unlock(&gsm->mutex);
 		return ret;
 	}
-- 
2.43.0



