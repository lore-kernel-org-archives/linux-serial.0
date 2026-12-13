Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150082;
	b=yuoL2kUT2Pc73OcnaQAIyxltqJapiGgqieIKK5jMI/mMwL/6jldqBU29STDhYBzvC7vl
	 nR58wo2Y0ww1VVu9zZsFVPtmQ5dDjnYZNC23CsxNcIRh0F/AZ5pic4NLZDkj3KRBrC1Pk
	 LHEqhMmWcC1pzZ6bYcTJgCa4jPP9Mw1nAVmkr6rm0gTLkIRik0lkt+PXqhwC9pzA9iuLu
	 BSoFku82GFTH0fPKpAv235s3eOtbkZ6u1sDg3zAUXPACUwG4XCtjoK/yplDCoNiB2uPhf
	 p8fUvRhPwdlBbvAYcZIDl0eJ+WZQ/1tEVkVTdieHq14vRTrwvXrDmUwXoSn+gLInxXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150082;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=yN+26uDX+CxtEPOfEqq+NG7ifeJKmLcOMrPDa5sQJKc=;
	b=LylDdBq0ihWIpDtuP+pWM1TUhhlADFYzAGXaZ62Ub61p8akB/wgldsKOBVRY0F4ltSQi
	 QAQbLaMOkmIJPXZnOGLqEyXMl+4MjttkJAWeeMlYo/pU9+F5oowK66fR3eZbOCnSHm98M
	 ZEzAi8SW7x6U/Kh+UEGs5SFDZb6iviSl0t5Tz6lr1IRmTsV1SldkTpe86vh4CTWhXxIZG
	 VvJQBQtXGHQRJ+BF7g43LHqQLhqlRDWx8XGLXFNhKJNEuWSctKCJy67QUHye19+cGOIU1
	 rbsi+ekqwpy2LrS0TMDyx2bIonZTmBY5yCHRVtkuZv6r7OtRMEY7IJM9A2d9VXluf5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NTeghKcg;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F3E606A329;
	Sun, 13 Dec 2026 08:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F3E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NTeghKcg
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b84214d;
	Sun, 13 Dec 2026 16:21:16 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:17 +0800
Subject: [PATCH v2] serial: xilinx_uartps: register clk notifier after port
 setup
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAHxVHmsC/zXMQQqDMBCF4avIrJvgJBpbV71HcaFmrEMhSmJEE
 e/eVOjyfzy+AwJ5pgB1doCnlQNPLoW6ZdCPrXuTYJsaVK4MKlSiQ7yLVQkskTqqyD5sDuk9exp
 4u6RXk3rksEx+v+AVf+vfQCxKXWiJRlcGjUCxx9YNcWN6hiXK+RMl2Sh7B815nl/7uv5lowAAA
 A==
To: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com, 
 linux-serial@vger.kernel.org
Cc: kees+treewide@kernel.org, andriy.shevchenko@linux.intel.com, 
 soren.brinkmann@xilinx.com, jakub.turek@elsta.tech, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7defb603a1kunm7d519f5314afba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHh1LVk5JTxhPSkJNSRhLSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NTeghKcgSM95vnljtT5KG8nF5isGfq6f95epdWIQve2B9FQYwEl2VtakIn4U3/NQF4TfkpdY/o1+ZNDF0YIY53IvN1rI2VI68OsKT5mfd9WKWugBrbr08zK3q1DqvX6tdAROuCyUm9SBQA0T06M6AtXXCEJhFUZuppt/6XfdNnc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yN+26uDX+CxtEPOfEqq+NG7ifeJKmLcOMrPDa5sQJKc=;
	h=date:mime-version:subject:message-id:from;

clk_notifier_register() can run the rate-change callback before
cdns_uart->port is assigned, so a clock change in that window
dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
after the port is set up.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Register the clock notifier only after the uart_port is set up.
---
 drivers/tty/serial/xilinx_uartps.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..420d784edb58 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -1748,13 +1748,6 @@ static int cdns_uart_probe(struct platform_device *pdev)
 		goto err_out_clk_disable;
 	}
 
-#ifdef CONFIG_COMMON_CLK
-	cdns_uart_data->clk_rate_change_nb.notifier_call =
-			cdns_uart_clk_notifier_cb;
-	if (clk_notifier_register(cdns_uart_data->uartclk,
-				&cdns_uart_data->clk_rate_change_nb))
-		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
-#endif
 
 	/* At this point, we've got an empty uart_port struct, initialize it */
 	spin_lock_init(&port->lock);
@@ -1786,14 +1779,14 @@ static int cdns_uart_probe(struct platform_device *pdev)
 
 	rc = uart_get_rs485_mode(port);
 	if (rc)
-		goto err_out_clk_notifier;
+		goto err_out_clk_disable;
 
 	cdns_uart_data->gpiod_rts = devm_gpiod_get_optional(&pdev->dev, "rts",
 							    GPIOD_OUT_LOW);
 	if (IS_ERR(cdns_uart_data->gpiod_rts)) {
 		rc = PTR_ERR(cdns_uart_data->gpiod_rts);
 		dev_err(port->dev, "xuartps: devm_gpiod_get_optional failed\n");
-		goto err_out_clk_notifier;
+		goto err_out_clk_disable;
 	}
 
 	pm_runtime_use_autosuspend(&pdev->dev);
@@ -1824,6 +1817,14 @@ static int cdns_uart_probe(struct platform_device *pdev)
 		goto err_out_pm_disable;
 	}
 
+#ifdef CONFIG_COMMON_CLK
+	cdns_uart_data->clk_rate_change_nb.notifier_call =
+			cdns_uart_clk_notifier_cb;
+	if (clk_notifier_register(cdns_uart_data->uartclk,
+				  &cdns_uart_data->clk_rate_change_nb))
+		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
+#endif
+
 #ifdef CONFIG_SERIAL_XILINX_PS_UART_CONSOLE
 	/* This is not port which is used for console that's why clean it up */
 	if (console_port == port &&
@@ -1844,11 +1845,6 @@ static int cdns_uart_probe(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
-err_out_clk_notifier:
-#ifdef CONFIG_COMMON_CLK
-	clk_notifier_unregister(cdns_uart_data->uartclk,
-			&cdns_uart_data->clk_rate_change_nb);
-#endif
 err_out_clk_disable:
 	clk_disable_unprepare(cdns_uart_data->uartclk);
 err_out_clk_dis_pclk:

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b118-v2-151ebe7ed9d0

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

