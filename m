Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831242;
	b=V2qp7nk+34mU0HvzwV/atzzszmTAIjt3NwLRpqEawfc+LFCwZAV9UqEmLv7ghiUWXVGP
	 aXnnhZwlBbJjFPnryeFHkwDLPzulyQJuSCLnNNUwPDDmzRvpwdJ9477hik5ludO6Itu2a
	 C356ITXPG+aefOyo6OJzl6vmw0NDl7jE/tPrVnIhewPSfHgxEL5e4jw6hBcD9EL3jdvEU
	 FNMbybV07Xpg3FH1Z2SZ7JbrFDtbDF8QTIZUi2R0Jopb7DaMmyKL7iYWB/e/w/6xOhSAw
	 j4rzO9bjEiXUUZX6hpkY5CUcVAym15Sq4QEVADtISbxUEjCvcLXw7Vv5WiZ9KEt97SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831242;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam_score:X-Spam_bar;
	bh=pcqTK19rwwPFuoG1E7rpAgLGMLzGfPKxOjCsU2urTqg=;
	b=4Q25e8/skfRNxXu5rG4oMF/dNILB80up7mCacSdGC0Vqt0tIPTLBNLirL1tAk+KrxZ4b
	 Cu5FvgIVJm4CQu4uOr2gpoICg6Y9qybS8Mrsq16HpkskOlpBhW9w7TJRVmWnAMBm1XGhH
	 eMvFZwfPnDTEQVRxQamQIW5ABw1c+C3mblmr6QhnumT+aK+8NDG6T6keYNM0LA/+doL6p
	 u0k+YUaGqvtfrufxyh6CnXeGSJp/nrfpRozZAlfqT/eV2ym6etn+MXBI3KUdF4ZYW2/Y1
	 yDXXjV1piSBv4VhUnBjFr+6IRy+OP2QzeuVpLJlzM0az4apyrc5Qkn4WCsKsc3QAV/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=kGVV5OGl;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E4C606A32D;
	Wed,  9 Dec 2026 15:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=kGVV5OGl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:subject:date:message-id:reply-to;
	bh=pcqTK19rwwPFuoG1E7rpAgLGMLzGfPKxOjCsU2urTqg=; b=kGVV5OGl5hFSXJXgdSeMfZb0Tw
	lYRjWdEXvb0kuTT2a0asK7PakgOUDZ9wH8S6yOAtif7k4QWjUYqJX5PRJxcc/Jh47UbBBVX25R25t
	lx1H65eodiKUj8XpL09XccEn8l3aupsBOCRLQgeFNMcKZvnVArkC5BhtVPSYQJul5III=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=localhost.localdomain)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xbJt2-000000008MV-1Rpc;
	Wed, 09 Dec 2026 10:47:20 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	Tapio Reijonen <tapio.reijonen@vaisala.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2] serial: max310x: simplify clock management with devm_clk_get_optional_enabled()
Date: Wed,  9 Dec 2026 10:47:13 -0500
Message-ID: <20261209154715.237533-1-hugo@hugovil.com>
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

Reviewed-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
---
Changes since v1:
  - Added Tapio RB tag

Sashiko found one pre-existing issue, and that is already fixed and
submitted by Tapio:
https://lore.kernel.org/all/20261120-max310x-teardown-fixes-v1-1-eb52c8b612df@vaisala.com/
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

base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
-- 
2.47.3

