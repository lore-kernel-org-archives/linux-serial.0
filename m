Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152743;
	b=S9bBTCXaQCXAC4BqmFq+KTnp6W/QKSsgXTwHRexksbNCdOP0LAtATYs3tZw/BcrVSGFw
	 OQj3hZyIlhteUIDNg+R608Qn/qMwLZdVipkhoKZCdpBnvjgpA2LZyp1bKZX/z6pLWqltN
	 u2Sy/UOGHuwkRHDupqAlu3GjZG19Uc0lCQxQDJ1OaTDHL0rFVwdP9/m9BkFjGJyhgyEzz
	 b+khVEB7PTVibuUsrQYrNDfCrI/7NeH19AWyVGOIZrU4UqddFOJ4m7Zsob3gT8p9u5tVb
	 vqScmjyhLm8EYBifFfJzo7E1x5kDyvK9XLEs6tUybrxn2e1BkTrpSu3vCNf/iogVm7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8VxzNIOmg1H/4ABd9y1qvAp3LMj9QmCg15GKeeIJw2Q=;
	b=z7/QPU8s+EKvjqQyP6x+hazPCYTbAfbToFuF0PrEzDhLjZzPRYTGL7FBVFe5xiEHF+f9
	 cDw64cA2iTsgW81xmtFTrhbYJWjJzTXJL6PqP9lpHjFFjGJlsPyRkq+aVihYWb4rLaGv6
	 wxW9XwBdJIKa091wFIru+ejLPIIMXmfw8acgUWTVFNyv+qK+kh+vvKvUrT1etgIDXobTG
	 TdFTVkBJdAPUB85mmdI9lhBzlYCbXN/lxAaB9cII/YLx39UKXCCKtmntms9RkcmSIKfio
	 WC6lASol7GAdrJ/Sdyju3UfT4BigM6ZWuKueW41rNLNM4AZYotqtR+C9ZsAh8PXmVGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYknBTKy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9289606A327;
	Tue,  1 Dec 2026 19:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYknBTKy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152743;
	b=P0df4q2U661K0wKgB8lrjsUInHgExzlP21nLCQno5rd74vBs3RcV8TULCw5i8CwacZZl
	 h8jfLm9NkebiVLc+kCMIkzMTStvk4aLDbX0B94DZcuIKVGL7fChVjw+zfJjr26sAEFs10
	 br8KILt5fvyCNeXtaxQjbHFIfqRJIllN/SG/OkV5GP3x/UTtgytl9U90VVBqgmAJYRloJ
	 muhw+KhEcaU/Tu4cjBz0QmWUtQA2AlBN5CpWxy8M8ZzuO0zqVe7nKkq+tPT6WzRWoxZA5
	 sW99jYw84zwaSk0eiO2DEnMWTqWw5zW9heSmFjuOzL9rsBK+A26AADpRf/9egbYR2uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8VxzNIOmg1H/4ABd9y1qvAp3LMj9QmCg15GKeeIJw2Q=;
	b=d+7RmQOn/OJRFS3RvS5PQyUBL9RAWho2rn05Dcge7WMtMhHIgosJt+T/7r8lbDg0mGqK
	 7DMcG64yOCbApePo/KBoW5rVsbdWQOZIIjvD/+uimek5XCZrDpbagCD05toIhoh/gE55/
	 cW8mPnUMiNw4sgFfVxQb66FRb7iM5XYkv42FOdTi9vGh8rTloFxyuE5iIi7sEXQPzWdoV
	 SCHhdm32p6IlsVqCR1Gktn38ZS+AsSAWLeTwB6wohOdviKxG+I1QOHPCEcxZkNKfgkegB
	 pJzJG2vOJTvmSqMokpEKA58VYogZyS5mRc9m5gEy1raMuKJzIFc75UX4q60+xsI6DYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC93C1F0092A;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152743;
	bh=8VxzNIOmg1H/4ABd9y1qvAp3LMj9QmCg15GKeeIJw2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QYknBTKyEPX0mybVqe9548dkUQAWb3dD7grSlcF+2Ob+BsadT6syUcLk0oi1w3Zxv
	 fsse79CUahW6vyjupzkrAvtrMOp6mVzKSMK9Mm1/yTAMSmZK3gd0tjZ9cds38jKQv9
	 RDeEQmNBKWEBAhBhzKJ753+550Zq8S9VQskreO2Rx3YHmuKsVmKrvwzdAw14/dBlK2
	 ZBpUrlttKidqiHmdkD98N/NQHCCo3IVvd+VGDf6ZgzNNW0c2vQ+CfymGMuRpMthGzH
	 d+pTNH3VRzM5q/b/xyxJNRr6smHDnHkRUlxgYE1nFL2tVF//Yd695fwuu+oEwgBS7a
	 ZL1FEsINK0aNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E1DC24EFB2;
	Tue,  1 Dec 2026 19:18:51 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:17:51 +0400
Subject: [PATCH 1/2] serial: owl: Disable the clock when
 uart_add_one_port() fails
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
Message-Id: <20261201-s2p-tty1-v1-1-731a5142143c@mbzuai.ac.ae>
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
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152730; l=1353;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=1S1Qn3f702TwQppKkg0HqL12lsbCFbfO+E8SW0uAPsQ=;
 b=Hu8QvalKAZZlAKMpP2eKok+7NtZ64TXX/T7oq7OHLURo05P1tFId8vjs7gpi+4/CJ4qPd0AIP
 xt1IFaKBUOODiN3HBdFYQ8aCRKj9CreoYXshZOQDEaIuZoHKUdgT3sO
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

owl_uart_probe() enables the port clock with clk_prepare_enable()
before it registers the port. If uart_add_one_port() fails, probe
clears the owl_uart_ports[] slot and returns the error, but the clock
is left prepared and enabled. owl_uart_remove() is not called after a
failed probe, so nothing disables it.

Call clk_disable_unprepare() on this path too, as is already done when
the clock rate is zero.

Fixes: abf42d2f333b ("tty: serial: owl: add "much needed" clk_prepare_enable()")
Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/202609160937.OilPQS0m-lkp@intel.com/
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/owl-uart.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/owl-uart.c b/drivers/tty/serial/owl-uart.c
index 863363ddad00..98e6c1fec66f 100644
--- a/drivers/tty/serial/owl-uart.c
+++ b/drivers/tty/serial/owl-uart.c
@@ -713,8 +713,10 @@ static int owl_uart_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, owl_port);
 
 	ret = uart_add_one_port(&owl_uart_driver, &owl_port->port);
-	if (ret)
+	if (ret) {
 		owl_uart_ports[pdev->id] = NULL;
+		clk_disable_unprepare(owl_port->clk);
+	}
 
 	return ret;
 }

-- 
Git-157)


