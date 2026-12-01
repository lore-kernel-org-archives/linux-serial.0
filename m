Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152857;
	b=fucrdMm2wFoak9x9+c2B6mLtc2hIROQfXNT95Iv7ZzojnVuNPpBTVuXjKT6IdJ5A+ADv
	 sHM5kgl0a7mP3eg/fLoL9b+lietEaQN1EZ1qkUl0ydbcAxTb5i03Y1UH8x1QaSTxj/z1p
	 R68/1bhafDIfgLW91CwueXxRfbLJ0vKdzdinGYZXniuSee2QcKsGqci0+pQTuGvzHbVZx
	 P6+fL0xU5uyJWuwclQDtaOOg2WktlxyzkY3+953RpTXkHHlhxFCFcofiHDcowAOj9KUGX
	 U3hpnqFKwpoPCvsQFF3tIdSEml4CIaBQRZoCaaLz/3GI85CFFc0ktbv9gfcyz4U0GlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1gU/IR2LjnWbdOsdezlF+QoJ3xGLpC0p2dUBqSeiZ9Q=;
	b=fMF5aCyK6ceDhh9+FyC397GNrFvAWA2yJ9QsI/Q924LdHh+Cv8odbsKUwZYG92OuB5Ao
	 nHUgM3as2/PObDHqxbpIY2wTcKfW+rD5kOZufL7+jl7UFrER3KlL8N4Esl0Tl40tVP4zR
	 AEsp9Z+ttov5AJ+qJ0Em1zIql/MBBHTt+KaP5RvlF7qhIbzBaSxKKwefVWh+1j9ROEeB7
	 YUpOc5A0j5H5HQji0+FcktiVjhHy6bIkWfYb+rS/nJf4SBCVsTfwEDxfRcjEfWzMk/ytv
	 xYtk/CvusBGAPbc2FlaY5oSIWVFL+bpKDMaKVPLCPREEkfUmU/aDVlr36j3A0Ld28Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2Y7RSkn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B8A606A31A;
	Tue,  1 Dec 2026 19:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2Y7RSkn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152856;
	b=EGFV0a4nshPNva2f/x2HMMJYPQa8kyWy78l+9NiFMJCIi3j6lUiRtqDm41o1+1iYAS1S
	 oeWOg0vSyTZy+yvH2Zan+rKcJQkEIKTsnXSrfPOlkbOSYhXo3PuaUi9bDFMtyEeSugjEc
	 nxBNSLPYXMGXEuB/X4MboCL7/b+4DyGHpduw1ddOurNXWx9wy2x5GsXjGmOUhK+p8anRN
	 SMtd43mNw5huaqzDXw3LSE9JQ0nSyW00QOJWLfpNMKakFw3wpFIXks7C2j+50RQbPcvlk
	 Jz5/4e2RXFppIdrWRMBeJoguT9cict7R14pma2EQldvgiV06gIMWSZyPWa1F0tsT/2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1gU/IR2LjnWbdOsdezlF+QoJ3xGLpC0p2dUBqSeiZ9Q=;
	b=EsJkobLHmXt1UH+5l2eRFuJ+ekZPkFU/+b+rBdcbQ3ag1GJzk1HJ+vhvCzIbAoYR6VGH
	 NPnzbUuvz6ixDRpnq9ZtuJHpvCE334L9c/XsxiwFltOurRHVT5pexNtF5RLWXik9d/2sc
	 Z+bf/WIyWXGRMtoMbisdlhpUy5Jk4TKc9Cz2cr4N7ax62OjV5iVhxr4Jp7SqRD3hLB7zJ
	 0udF7FyUSOn7A/fVu81d/L5+qMr62Q/t8v3HuU3voTRtQEUnbwZTmAqJo610pvaG+HdQu
	 9UTdejIBaE9/nkM+vHVWxHf9B0glVny32LEj6Ri7/XExXQmsF7dXRcz1v3x9SGDEYRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B45261F00893;
	Tue,  1 Dec 2026 19:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152856;
	bh=1gU/IR2LjnWbdOsdezlF+QoJ3xGLpC0p2dUBqSeiZ9Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B2Y7RSknbMO3P4rh8PjP1DLrGFcSUYTPI/pdM1bAAm8QWFnLX+cBUn25rVIOmX+RD
	 DX54OuVANWqMw57U2ZBlQyKYVDq7YR/CBG3tkVy9wVzbRZ8io92JMIZu4o04xCzx29
	 vnXNPKPhBcET36vuNAl+ngCOG1KTVRBz21MAyPS1dGHbZjYwBZej+ekjAsammQs2J8
	 61Gp93UWP7biTwgxx2s0LO9M2wI2NvZ1TnLX4QkAx5H1B3yGWuTjUroal+6QJhkAPe
	 djMNx7j9bfEvkh6SRXohLvV9TKqUuR97qOpiaajbjfRlXxUp46eDnjZ6Fud3X/uvwK
	 RM1oM8GZjeWuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 451CD4EFBE;
	Tue,  1 Dec 2026 19:20:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:20:52 +0400
Subject: [PATCH] tty: serial: ip22zilog: Free the interrupt on unbind
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-d26-v1-1-a39b4ded58a6@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRCSWuIhZtDcYC6SAScXfF8
 kv+9y4QCkwCdXJBoIOFlzlCpwn40c4DKe6iATM0GjOtBFfVoVHeeFOUOrfOVRDrNVDP5/fUtL9
 ldxP57Z3DfT8bItrhawAAAA==
X-Change-ID: 20261201-s2p-d26-c6c65714abb8
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152854; l=1818;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=dAl6ofPr9UZcZ2aPHI9qHhXRa+nqCMG2TpFftjJXB5U=;
 b=/7iGbKzSMiKyzmILYBjcyz42oLdXsgPbhOG9swm0H0pQVL3+L2qLEJxZKghDjYPMVgpo2XI36
 bSRtp2uJXPWAIvaV0kWT2sd3EIHpt76ezIQoM52B9ysE1Gd+S/1L6Ox
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ip22zilog_probe() requests the interrupt with request_irq(), and
nothing frees it. After the driver is unbound the handler stays
installed, and the next probe fails to request the interrupt and
calls panic().

Request the interrupt with devm_request_irq(), so it is freed when the
driver is unbound.

Fixes: 3fc36ae6abd2 ("tty: serial: ip22zilog: Use platform device for probing")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
The interrupt is never freed, so binding the driver again panics.

I found this with spec2patch. It has formal specifications of kernel APIs
such as devres, runtime PM, clocks and locks. Each one says what a call
acquires and releases and what a driver has to undo on the error and
remove paths. I checked this driver against them. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.
---
 drivers/tty/serial/ip22zilog.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/ip22zilog.c b/drivers/tty/serial/ip22zilog.c
index 3fb8fdf8a853..e887e01fb4d4 100644
--- a/drivers/tty/serial/ip22zilog.c
+++ b/drivers/tty/serial/ip22zilog.c
@@ -1091,8 +1091,8 @@ static int ip22zilog_probe(struct platform_device *pdev)
 	up->port.dev = &pdev->dev;
 	up->port.irq = irq;
 
-	if (request_irq(irq, ip22zilog_interrupt, 0,
-			"IP22-Zilog", NULL)) {
+	if (devm_request_irq(&pdev->dev, irq, ip22zilog_interrupt, 0,
+			     "IP22-Zilog", NULL)) {
 		panic("IP22-Zilog: Unable to register zs interrupt handler.\n");
 	}
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-s2p-d26-c6c65714abb8

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


