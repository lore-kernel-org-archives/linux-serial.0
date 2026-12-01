Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152741;
	b=qv/JlkDUGw/fHg85Ce4wwW6Q/IlZ2Sa3pquQiPewsPiEcXuk8gJjLHrbpoAcCK3N5HA2
	 SRflRaSuM50tTcnwf0FF2Nd/rN6QzY4E2qp5+PvSH0uD/KjnYCyGX/CHUPr5bKh2inbLg
	 p6vXKQAxbuN0LL3TKA1G0hWRVe+ZuNzPsWdx2a6oeYkJ9oTZ8vbB8Vd/UV8eitV7Hfz0d
	 QSBc11mjF07x/HpsMpxuldiuUNuc+eNoAbyT67rZp/Je2zWL9E2LfuqtdpOTnMTxtMHiI
	 A/BQnaOXENTy7pN5UzHaSUz69gLhWk9dA9fzeZAC304ecKkzTK+gVAkHyN6Tphr7kzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152741;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=;
	b=udDKGaFBBwc7Cy3hkZylidqF6ZEcqC+Oyk2sTcfz72EZKBieoA87zwhLT+YmdsMiW5G5
	 lGKtk7R51vDE8/i7mf6SovY+fDui/hjYml9+7nf6EY2YpXhbI/emcMio4xgz64RJz+kNF
	 4vth7kptt/Ga0Hy9YB1LemPewtk5A1CdZXWaR3VgcZ+CN22oJBVZmd4tkibegFrarwhj+
	 Qe8pZnztE24szK8d7daXzhefo5sWyzlr5qfbhg06hK209IYA0tUx2UVskUkXzVFG2Xoge
	 8PiOdbFSiDlj/8qH4mizZiRteTVy0krKKTotcXcyuXEcFgHkvWFgnpYop+If37ruDiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYUREPh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14275606A32A;
	Tue,  1 Dec 2026 19:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYUREPh8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152740;
	b=mO96IdqCJSZIT7jGRtQPilFViiNHelc+MXsLHzHnWyWXuRaG2INcxKvQ4jWPzZgADWQy
	 Fy7gwlTtZPjlVyPAuuSVBn+3VEOrxMq7+pAkKDP4x/KNQfm2PQDBb1QxpaJiPrTYaOXnQ
	 sBUSrwUYUPOoXmJm0+FZix5QZSbLYMsRHMu8TurFmbdWGy7vLciN1PGeZy6JjHIA8xDiM
	 1pheiSb2BmAZ/2SfaURcBC0K0X2bBzVNgto1zG5vqFtzL/Rao3OaS8fhjgW6tZV7zxgSN
	 a9s+FhsFPVAfCvQhLm2EFsNK+87h+6ITURXIPnOqwyGMBNX7FyAX4//YdfmpnalW2Vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=;
	b=D8m8zG1h7/ed3qduAVHj2Y2uS65E6twJaJ3DwF3MxfpGb/tZ5G8RRKIlUM8ocG0VqmEi
	 EzL8TZhm9O5QLvYZ4J2E0vwCmlvtSx07p8S/pK8T9A3wKHcGW3fILmNSTIwVjFM0fwEJf
	 JBEkx+D1TtUZRLPeFcmyQDyDHVrnwF2stC7Ik+7Iub7N8cXojpkvG6g6ksKGbvhzwh6mv
	 QGfnAaKJHyiQ+zhONN3mFzt0fA6P0Lfd/hT5Rz7rsTUS5FZ4f8kXlTk7iQwR43DRe0ihT
	 uA0C+LHdK82ZWti4JdhpSaTjxatHi5SC/fw/GCx8gzEL7nRVbq8uidXfhSyilarr2RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC99B1F00929;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152740;
	bh=lKiHH+Yf0z894le7CeUbaAex8WcVnNpzV7FnxvCv9+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dYUREPh8Ul5E5HO+wgptNbEni/vY2LFhXeD5/ZPqQiudYi0Ae2m0pLNTSucbec2u2
	 tKSPmBtqWyGCSPD/0Vr3P2+ByaqbLfNHqv6sXzDasgfv/kvWXDWKbmXPzSFGTo6I+8
	 fEfOV+CprWLyM8YBjvGpnfDPI6Fh9ao5fLL0UZIKar+Nu+c02vZfkBiKmx2wjhCJ1J
	 fyHMEEz2l8NF98gPkS5n0ZLqMd0+l+KCZ+ZBY1G9L95ZbMX3pSuEZwrORgpvJ5/GQ4
	 55XuLZG96QZaB72TDSjDGmoqyZXDRlwtb4pIQxYfPorvqhsS8XInlg706h5yOtchtX
	 7l5kz1QB56vOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 129AE4EFB5;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:17:52 +0400
Subject: [PATCH 2/2] serial: uartlite: Undo clock and runtime PM setup on
 probe failure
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
Message-Id: <20261201-s2p-tty1-v1-2-731a5142143c@mbzuai.ac.ae>
References: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Amit Singh Tomar <amittomer25@gmail.com>, 
 Peter Korsgaard <jacmet@sunsite.dk>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152730; l=1505;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=il1JU13uXy1vUPLh32L9ZKbTzqXyF4LjMeGxZVV9cHo=;
 b=bPJVms0LpLUmZQIHwsxY1d9BjXkMy9ZdJ1pMZd2DN4McIkoWbmT5mA7xbpmnocqfFkjbFSLv8
 7znyBV3ZuHSBKXuKxL104WY3ZoNyO6VSMGWHQtNN/NPJ86QeYpwDRZg
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ulite_probe() enables the clock with clk_prepare_enable() and enables
runtime PM before it calls ulite_assign(). If ulite_assign() fails,
for example because the port number is not below ULITE_NR_UARTS, probe
only drops its usage count and returns the error. The clock is left
prepared and enabled and runtime PM is left enabled. A later probe of
the same device then calls pm_runtime_enable() again and gets the
"Unbalanced pm_runtime_enable!" warning.

When ulite_assign() fails, disable runtime PM, drop the usage count
without idling the device and disable and unprepare the clock.

Fixes: 14288befeb57 ("tty: serial: uartlite: Add clock adaptation")
Fixes: 5bbe10a6942d ("tty: serial: uartlite: Add runtime pm support")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/uartlite.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/tty/serial/uartlite.c b/drivers/tty/serial/uartlite.c
index b9a14dc2f2fd..d2dfdfde72a2 100644
--- a/drivers/tty/serial/uartlite.c
+++ b/drivers/tty/serial/uartlite.c
@@ -881,6 +881,13 @@ of_err:
 	pm_runtime_enable(&pdev->dev);
 
 	ret = ulite_assign(&pdev->dev, id, res->start, irq, pdata);
+	if (ret) {
+		pm_runtime_disable(&pdev->dev);
+		pm_runtime_set_suspended(&pdev->dev);
+		pm_runtime_put_noidle(&pdev->dev);
+		clk_disable_unprepare(pdata->clk);
+		return ret;
+	}
 
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_put_autosuspend(&pdev->dev);

-- 
Git-157)


