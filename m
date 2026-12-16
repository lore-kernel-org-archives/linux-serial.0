Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409659;
	b=QoCheexy3lFhYbHUnYiRuFgmv79bTZe//cDA2WSFx54UUIwodfIw9m0iz5E2T35yy2JI
	 6AXdBh4jB0juPJxqU+WUzBn7J/CkREtGnGqsinF1yVrrAfCEaKrfMp3YI73qI4kazmsj6
	 RozQc8+bBHL3X8AKJtt2cQg40WnLtmUsyZ52GPTMosgTVVskNLhxOuSZCPHcJ/MKm9IAi
	 MWGheC5gvNqTQU6RLwZkVbM2HUJg3W2ODUZPFVjLdRnuoLpkvEUw5/vZiBjYxcvgqBXXQ
	 SaTNK3cwW6HPmIIUPl8N+jJB34oURxruf9pYiasececHo4R2Rpk3Re4TIw4rarkwHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xeQyKKI+e9P1I4L2gt9h//hWSXF9mV/gtCliqun6roE=;
	b=C/CR1rUXNcf+Z7Eb7UScDRkIHpzN8vFVcR5j103Gwf2vA6HkzjXu0MqQabJih5WI+PuU
	 vawazJmSelQ+zj294jBCIWC2qADdbVQgUAiJxLvBlxPaTUSf2eR8ZQap2iyfgYy+1XhsP
	 L7L7zd2mtotOVMB9xosvD405s6wOpf0dlwtyXbTj+tkZUUbmE/1OEcAOjiWsv/41QcqIr
	 I0i5tkf7UlG5Le8Kmgbw4lNHce3EhjpsqRAz7EGZAhroUcQTPSQEakRh4KN8xb0yfOY6h
	 Dso/ePTywmKnIgLl5dgOFewUWtUy/neTwue22kjsTpCQg0CanbygopiZTDMuu0Fl5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbCaFqgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AD1606A329
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbCaFqgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7281F01568;
	Wed, 16 Dec 2026 08:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409659;
	bh=xeQyKKI+e9P1I4L2gt9h//hWSXF9mV/gtCliqun6roE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbCaFqgY0hjcBameWOsPZoFnzylPkwyb5QYAvXsDVGZQcOrQlU3iuDAX1q2DzNMZ9
	 V3h5X61aGhAC7B1KD4JKiO7vc14+FIA1v9tekcUFl8sd/FPbP+8cOVbqD1hOZ+Z2M1
	 2offp9c1i/2ZpbsyU40uSIz7IwcPxPP2Zkz11kupnNC5Vru/DoOZ3zCWhuVqPft6wT
	 GzK0v/EKSsoQv6Ik05KM7L+B64wLUAW6biGvGNQ2Ld/GmWvVGofE5Mn1FbCEhfO8gP
	 +DBSvcK6OsdyQVMmUzmfo5/HNB35c3vxFPsL++VLzRnR0YYUhNwUrYaWVKu3P6Gdys
	 XP9eW4ZezNmAA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 10/19] tty: tty_io: simplify __tty_fasync()
Date: Wed, 16 Dec 2026 09:27:12 +0100
Message-ID: <88ab72b911594cc45d8bb8f825efc9f0a2a64856.1797409533.git.jirislaby@kernel.org>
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

Return directly instead of jumping to the out label, which only returned
retval.

And fold the 'on' check into the fasync_helper() result check: when
disabling, or when fasync_helper() fails or changes nothing, return its
result right away. The remaining code, which sets the file owner to the
foreground process group (or the current task), then no longer needs to
be nested in an 'if (on)' block and returns 0 explicitly.

No functional change intended.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_io.c | 43 ++++++++++++++++++++-----------------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 3e5fa4646f88..23d429207f9c 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2223,41 +2223,38 @@ static __poll_t tty_poll(struct file *filp, poll_table *wait)
 static int __tty_fasync(int fd, struct file *filp, int on)
 {
 	struct tty_struct *tty = file_tty(filp);
-	int retval = 0;
+	int retval;
 
 	if (tty_paranoia_check(tty, file_inode(filp), "tty_fasync"))
-		goto out;
+		return 0;
 
 	if (on) {
 		retval = file_f_owner_allocate(filp);
 		if (retval)
-			goto out;
+			return retval;
 	}
 
 	retval = fasync_helper(fd, filp, on, &tty->fasync);
-	if (retval <= 0)
-		goto out;
+	if (!on || retval <= 0)
+		return retval;
 
-	if (on) {
-		enum pid_type type;
-		struct pid *pid;
-
-		scoped_guard(spinlock_irqsave, &tty->ctrl.lock) {
-			if (tty->ctrl.pgrp) {
-				pid = tty->ctrl.pgrp;
-				type = PIDTYPE_PGID;
-			} else {
-				pid = task_pid(current);
-				type = PIDTYPE_TGID;
-			}
-			get_pid(pid);
+	enum pid_type type;
+	struct pid *pid;
+
+	scoped_guard(spinlock_irqsave, &tty->ctrl.lock) {
+		if (tty->ctrl.pgrp) {
+			pid = tty->ctrl.pgrp;
+			type = PIDTYPE_PGID;
+		} else {
+			pid = task_pid(current);
+			type = PIDTYPE_TGID;
 		}
-		__f_setown(filp, pid, type, 0);
-		put_pid(pid);
-		retval = 0;
+		get_pid(pid);
 	}
-out:
-	return retval;
+	__f_setown(filp, pid, type, 0);
+	put_pid(pid);
+
+	return 0;
 }
 
 static int tty_fasync(int fd, struct file *filp, int on)
-- 
2.56.1

