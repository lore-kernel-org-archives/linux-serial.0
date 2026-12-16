Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409662;
	b=hDKwRd/9bTc904q9j7SKyL8OX52ZWtQmAiv86gI6jOCcurhkdmEysYkpSG4KVKMCRoQG
	 aSHw+c9WkXM0CX8rIq6A5pXy1FJ59qvf3kBoepz0+8lupWISySpD7ArCWjN++ggZJnN0B
	 HGG6gC4/3Yfis90X6yD5rfNfEPIhhsbnXtH7nuUSxioJW+D6b7y8W4KRLHSAl2Lqk0aJT
	 9T1vNpbLDP/CMs8b/jdGaU7aELAZX3hMj0IsmSJoBuKJLXMk42ZWddiGio1g5HDpb/Id/
	 Ea9LA13fRee2FRV9mP2YyVnpy5RDcYi05kH26Gi6B6WqygCU0JQRgeig8GUHmECeP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+ga/+BV1eu6HzAhhFj2dU15zkXZTXIeHMGiQs1ZvnXU=;
	b=3fZxZ+qhGYxhYLIs6VT25SxvVsMPY6M4NVorbc9w1rgYXGY4y/Sg++9d+v6XMD6TbsEN
	 +TpnoWgUVfw9e//QkmZcNiCuhme0vrq5k2qSxqvGzgXUz/SAyoQpyrZJTu3KSp/F+c5I9
	 biEHuJqYjjC1Rki32Ld3bjiPu8Es9kZWyVLeAdWEJak7zFAlNHM1sqwauzI26NlrpFVT2
	 0dUZmaGD6TmoMDu/Q49vzPV6mt+1otaPtTTBxbeaIpMHQWZG5LE3Qq0kCvF11tHM+w6Vp
	 HetoRKB34shMAJlHeR6jpM4UkMUNk63igEJWYX84vUv5PIsJizo3UMmMv943YJ9FOCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mat+l81K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1D9606A322
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mat+l81K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135471F00936;
	Wed, 16 Dec 2026 08:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409661;
	bh=+ga/+BV1eu6HzAhhFj2dU15zkXZTXIeHMGiQs1ZvnXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mat+l81KIi1BmPFkDM3nqs93DagOY97xZ63STWXaAqkAhHUZ8Eb3VA6lbUP3TcWLG
	 MahBQkX2X0C0iuaDKtXyVIPFKSfSiY9scnGw4zQglxLCyaaIXyieluWH/u1S6LvFMZ
	 9OsTYH23eFpACVOXGv4wT5hG2yBYCl0DECzq58NEDA80GGsM6e43jmoR8lkgq9RMwR
	 zcqWwFvZiZELtbTT0NgjQYanus43rHaETzmj48628vaeZqSg2pWlPt0K8LS2zmpWby
	 7tsd8l3pYizVKoNeeiEEcGhhiyqU4gNkiwUD2XE99cDphKyBLd16A1UHFVch4AeZw8
	 pbXLNSAzYPjfQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 12/19] tty: tty_ldisc: use guard()s
Date: Wed, 16 Dec 2026 09:27:14 +0100
Message-ID: <97f271724d5f0d23e82884c988b7e65a282e78f3.1797409533.git.jirislaby@kernel.org>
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

Use guard(raw_spinlock_irqsave) for tty_ldiscs_lock instead of the
explicit lock/unlock pairs. This removes the flags variables and lets
get_ldops() return directly instead of tracking the result in ret.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_ldisc.c | 35 ++++++++++++-----------------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/drivers/tty/tty_ldisc.c b/drivers/tty/tty_ldisc.c
index 27fe8236f662..2c97e67b34ca 100644
--- a/drivers/tty/tty_ldisc.c
+++ b/drivers/tty/tty_ldisc.c
@@ -57,14 +57,11 @@ static const struct tty_ldisc_ops *tty_ldiscs[NR_LDISCS];
  */
 int tty_register_ldisc(const struct tty_ldisc_ops *new_ldisc)
 {
-	unsigned long flags;
-
 	if (new_ldisc->num < N_TTY || new_ldisc->num >= NR_LDISCS)
 		return -EINVAL;
 
-	raw_spin_lock_irqsave(&tty_ldiscs_lock, flags);
+	guard(raw_spinlock_irqsave)(&tty_ldiscs_lock);
 	tty_ldiscs[new_ldisc->num] = new_ldisc;
-	raw_spin_unlock_irqrestore(&tty_ldiscs_lock, flags);
 
 	return 0;
 }
@@ -82,38 +79,30 @@ EXPORT_SYMBOL(tty_register_ldisc);
 
 void tty_unregister_ldisc(const struct tty_ldisc_ops *ldisc)
 {
-	unsigned long flags;
-
-	raw_spin_lock_irqsave(&tty_ldiscs_lock, flags);
+	guard(raw_spinlock_irqsave)(&tty_ldiscs_lock);
 	tty_ldiscs[ldisc->num] = NULL;
-	raw_spin_unlock_irqrestore(&tty_ldiscs_lock, flags);
 }
 EXPORT_SYMBOL(tty_unregister_ldisc);
 
 static const struct tty_ldisc_ops *get_ldops(int disc)
 {
-	unsigned long flags;
-	const struct tty_ldisc_ops *ldops, *ret;
+	const struct tty_ldisc_ops *ldops;
 
-	raw_spin_lock_irqsave(&tty_ldiscs_lock, flags);
-	ret = ERR_PTR(-EINVAL);
+	guard(raw_spinlock_irqsave)(&tty_ldiscs_lock);
 	ldops = tty_ldiscs[disc];
-	if (ldops) {
-		ret = ERR_PTR(-EAGAIN);
-		if (try_module_get(ldops->owner))
-			ret = ldops;
-	}
-	raw_spin_unlock_irqrestore(&tty_ldiscs_lock, flags);
-	return ret;
+	if (!ldops)
+		return ERR_PTR(-EINVAL);
+
+	if (!try_module_get(ldops->owner))
+		return ERR_PTR(-EAGAIN);
+
+	return ldops;
 }
 
 static void put_ldops(const struct tty_ldisc_ops *ldops)
 {
-	unsigned long flags;
-
-	raw_spin_lock_irqsave(&tty_ldiscs_lock, flags);
+	guard(raw_spinlock_irqsave)(&tty_ldiscs_lock);
 	module_put(ldops->owner);
-	raw_spin_unlock_irqrestore(&tty_ldiscs_lock, flags);
 }
 
 int tty_ldisc_autoload = IS_BUILTIN(CONFIG_LDISC_AUTOLOAD);
-- 
2.56.1

