Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228926;
	b=xmjn79SgcIdaW48mKOxBuzs4uZlABZTTv1mDpGtFuifyQKw9wLz2Glno23XeZxmPZi3o
	 LWxB31jjbwPdQME29+CHIsgSdDUgmkz6K/kLuo2E9Ae/vpphsWJdcIQLjqtco0dxdCA6m
	 Vr+6B9D+AqISfCHkfxPuuC0dLGy36yX06UQCBaeXmKh6RKUnXk6A2xR7vRZO34MsccIBh
	 mow1WEoMn6lrrvkNKBOPoSK9tX7WwjPsjSZXX8K61Ex11lymcgRK5r3A82apeIq0mXgSS
	 6LLFCE5eMdpKCyOk8/ODHoUoul9f0WrAgmemxHHbM/qfpj7hgt9qbE7U/Rr8Hlkdujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228926;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam_score:X-Spam_bar;
	bh=Fc+ccuXwq02NmQoz6TlbXD/3XcMy/8MuuJXiN8i8CFc=;
	b=15HiI+YdnvBWa51FmLhqlOSdU51HUNJY0yVUtYOKKxuIqTtzJXuH5eqycobxGqZRR8m8
	 J+NfVVUhY5/EIHv2aca+dUR8xTWg9zd5Bvv5en68cxpRnggsDHDkDx0HQVtABog8tSrj/
	 X4O51J7SOCgufLHrF9qcVJER3PU++pBGdLE2EmISdRMQ24P3RBE1Zf4msDgubBN0VMZy2
	 dIH0F6Lf7mxLUwRYHF7IrK+iurOi6lvLHYJdXRT9C20j8fieQDULXvlVH6eK80oczFeFZ
	 hq+wa/ZPqlTZmbMhVe5nok1njsPrSSjSPaHUw/+1lf24ZsLog0yHI2boEEkYb6MAFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=dxHPzAVi;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72335606A32E;
	Wed,  2 Dec 2026 16:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72335606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=dxHPzAVi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:subject:date:message-id:reply-to;
	bh=Fc+ccuXwq02NmQoz6TlbXD/3XcMy/8MuuJXiN8i8CFc=; b=dxHPzAViMfbW1FsMna0Eo2Iy6I
	yFs+pEqN/XzBwHcU8Oj7cV0oSF0AfuQzzFHi4UBf/OwoHQMuPe15fmmIO4Kox3DWTbqsAoZosZ8Gv
	zcRomvC71ov7DnHiI0qvnFgV/8i3+H19v4OHqYnuih1nlF7/VC9D5uJeAx4qySp+t/Cs=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=localhost.localdomain)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xYnCG-000000003fP-3L5G;
	Wed, 02 Dec 2026 11:28:45 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH] serial: max310x: simplify clock management with devm_clk_get_optional_enabled()
Date: Wed,  2 Dec 2026 11:28:18 -0500
Message-ID: <20261202162824.34779-1-hugo@hugovil.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam_score: -1.0
X-Spam_bar: -

Use devm_clk_get_optional_enabled() helper instead of calling
devm_clk_get_optional() and then clk_prepare_enable(). This simplifies
cleanup code on probe failure or driver detach and allows to remove
out_clk label and associated gotos.

Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
---
 drivers/tty/serial/max310x.c | 27 +++++++--------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index de8a1f05cf30e..8a71127c29210 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1880,23 +1880,17 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 
 	xtal = device_property_match_string(dev, "clock-names", "osc") < 0;
 	if (xtal)
-		s->clk = devm_clk_get_optional(dev, "xtal");
+		s->clk = devm_clk_get_optional_enabled(dev, "xtal");
 	else
-		s->clk = devm_clk_get_optional(dev, "osc");
+		s->clk = devm_clk_get_optional_enabled(dev, "osc");
 	if (IS_ERR(s->clk))
 		return PTR_ERR(s->clk);
 
-	ret = clk_prepare_enable(s->clk);
-	if (ret)
-		return ret;
-
 	freq = clk_get_rate(s->clk);
 	if (freq == 0)
 		freq = uartclk;
-	if (freq == 0) {
-		ret = dev_err_probe(dev, -EINVAL, "Cannot get clock rate\n");
-		goto out_clk;
-	}
+	if (freq == 0)
+		return dev_err_probe(dev, -EINVAL, "Cannot get clock rate\n");
 
 	if (xtal) {
 		fmin = 1000000;
@@ -1907,10 +1901,8 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 	}
 
 	/* Check frequency limits */
-	if (freq < fmin || freq > fmax) {
-		ret = -ERANGE;
-		goto out_clk;
-	}
+	if (freq < fmin || freq > fmax)
+		return -ERANGE;
 
 	s->regmap = regmaps[0];
 	s->devtype = devtype;
@@ -1920,7 +1912,7 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 	/* Check device to ensure we are talking to what we expect */
 	ret = max310x_detect(dev);
 	if (ret)
-		goto out_clk;
+		return ret;
 
 	for (i = 0; i < devtype->nr; i++) {
 		unsigned int val;
@@ -2082,9 +2074,6 @@ static int max310x_probe(struct device *dev, const struct max310x_devtype *devty
 			uart_remove_one_port(&max310x_uart, &s->p[i].port);
 	}
 
-out_clk:
-	clk_disable_unprepare(s->clk);
-
 	return ret;
 }
 
@@ -2105,8 +2094,6 @@ static void max310x_remove(struct device *dev)
 
 		max310x_power(&s->p[i].port, 0);
 	}
-
-	clk_disable_unprepare(s->clk);
 }
 
 static const struct of_device_id __maybe_unused max310x_dt_ids[] = {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

