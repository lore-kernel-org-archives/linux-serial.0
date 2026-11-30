Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079451;
	b=qXrIFq8F67+n+ILc6H6MTBuRIfvcJOKcjmV/vFaoo+IqongDWoreIfM9zsI43EYF1QGb
	 BJ3rwf9Nn5SRpKmlGatbFX2TPzfR5GYeV+6qtWnI2lRt7GXaXqWB4QOmlNe4/ikf57dOj
	 T8HFa7+dKSB8YNeBmD2EoickEZfMTWG7mTC1Kz8xrokBoNvra3+DdI+/3MmYcxwdU1HT+
	 m4MSQ72euP0ahxqUumaS/ccsckpmUKd93WFxmIsgOWCOK055bIu7k6ZV7XfG53QweRCHx
	 hhdU0clAFWXAZwgxn8/G0vmFAMZ+VrKk6WmX8qx4+h/YhIMIt61+cIzG610RyYb2vFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079451;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C2RAOGgHAk4JtYMmKT5AYbtzU96S69COfO2OaEMpmX4=;
	b=qbqE9hyykNTsl3odj6trJ/Bqlo9hEt/FRkKtjNeZDZzNMgbBn7VBEcp2DPGbARtRc41N
	 zQ7LbFFjx1a2HRLQHppYOnubEJNOIq3L5fcO1DqPTWHfjoB8lG+3I3S/YqzacPTFSKFzg
	 vLWDnJQZ5go+EeqQ06isR+OXyp+pHHcTmZyYXKouCN9QVwZyXdpjtGZRymRMXyvDaNL1l
	 tk2nm3WlOt6Qu4RWh81A3b0ahszVOYIP9CZp53dZPfVTCnHbo+Fui14/M1d/8ZoI+jTLR
	 OXp9231cgVPeem8hITSC5I5EZlS0ARlbw+Esjqv6cvedMyY12/qgE+85IDv9hwTr3Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ich1Pvr2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1DA606A329;
	Mon, 30 Nov 2026 22:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ich1Pvr2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079451;
	b=q4KIEWCAHJr9LV5JuG+wX3ACEeoesO81Cd5Jza/ojiJV4KcXfbl41wgCvlZ9kwrS5Hnu
	 dk6OHr6hRRed83VzJzMg3vJrxvd9n1SPBCNotI4MgEN/uf/2s9gUcW2tylLyvr6Xwhylp
	 Cg5ggnV3q+hAU0Zqq4W4cqRPUpvebrLqcw2i5btMcJ4NcMSNeGoKuleOVg9AwznNQ3UhZ
	 iMgqe+3zE/U72ohnpT4a9nT6GaINnIDvIelGLaoHqz4QL+JpOTJKBusrmqCW5j+e6rciJ
	 94NKyIfwbc25tdUnhm98SXzqY2LpOy5nieiCOmkh+e5dNo9nJDO0xd3XtIvr12uohmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079451;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C2RAOGgHAk4JtYMmKT5AYbtzU96S69COfO2OaEMpmX4=;
	b=KCXqrPSa1E4YyONciFRHctSScE8LgUqB/tldXJ0u5BtgXxfhrAHEv4KCndk7VDSIL9tK
	 oFS3EgEW5btKQlhLgypEIuhg+m5I5zGDu/lXpgF8QO8wDTnJCLArQmJ8JKxflgQO3D8ls
	 LzT9xMg6XH3N5siVmYh6E+5eZ5x3+5jrWgt9C5epc5CRuSVdhBfludtvqM88nCexoBrFg
	 9b/4Rof/SITFlBIA5nHcgKwPP5BbCvdlNAPaJBaqYubBi7ZOgtNeGj9AX6myDa3oljQYs
	 6GLc1eQUfcswmbHdbIXaKsO3zfzjO26a7CZDxHNdp/La9zwn8+XOrfkl77E8Xx26g3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C38931F00923;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079451;
	bh=C2RAOGgHAk4JtYMmKT5AYbtzU96S69COfO2OaEMpmX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ich1Pvr2HFyHIgP34Lee4otBmmcQVOKNDv2/swac8WKaCChnpgsxK/4Ntd/+NesLP
	 xU1JMHn1IMeJstTpa62J+vD8UGL5xaVybyuJxZMuK01WY4Bz5VbhQ/uYNEw7FO7NUp
	 4LTT/ycEaoSeuxU6P5E9pZvxryfJEUnbOjvxpQ3XAH3xZOLr6nD3R6A0T6UbWFXeAr
	 93T8OSTZfXEjmLjiSBq6R7IjOwU8hQTeBQ7IGol0lFIwBnU8KidGfkUs+iwUFEEkMa
	 KCyIz6oNoVzdYlUWZaVLO5RHinDEz2/s3kkMfYrc957OOdFvRrOQuK3tJJbaJ3trRW
	 sqvehN5Zol49Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B4AE4EAE6;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:57:17 +0400
Subject: [PATCH 1/2] serial: pic32_uart: do not free an IRQ that failed to
 be requested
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
Message-Id: <20261201-s2p-v02-v1-1-3d50322ceb25@mbzuai.ac.ae>
References: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alan Cox <alan@linux.intel.com>, 
 Joshua Henderson <joshua.henderson@microchip.com>, 
 Ralf Baechle <ralf@linux-mips.org>, 
 Andrei Pistirica <andrei.pistirica@microchip.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079439; l=1870;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=yG4erdoRW+uompUnGP01KJtFw8Ymx1HfL0tKStlh7qI=;
 b=SJo9ZtxL2d8P18AJy3LKbloyUtNXbISU4f+rFDC6XngSQr+Efsa4WyPxFUv6W9x7zhVKkIwC8
 7dooTYcXv1rDmDqCOMwaKP3UY8NiWjWS93UmfMFoDpf9PY0vkHE0K5U
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

When one of the three request_irq() calls in pic32_uart_startup()
fails, the error path jumps to the label that frees that same IRQ:
out_f after the fault IRQ, out_r after the RX IRQ and out_t after the
TX IRQ. free_irq() then finds no action for the port and warns
"Trying to free already-free IRQ".

Jump past the free_irq() of the IRQ that was not requested and only
free its name.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/pic32_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..6c8874e50fa4 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -498,7 +498,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_fault, ret,
 			pic32_uart_type(port));
-		goto out_f;
+		goto out_f_name;
 	}
 
 	sport->irq_rx_name = kasprintf(GFP_KERNEL, "%s%d-rx",
@@ -516,7 +516,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
 			pic32_uart_type(port));
-		goto out_r;
+		goto out_r_name;
 	}
 
 	sport->irq_tx_name = kasprintf(GFP_KERNEL, "%s%d-tx",
@@ -557,13 +557,14 @@ static int pic32_uart_startup(struct uart_port *port)
 	return 0;
 
 out_t:
-	free_irq(sport->irq_tx, port);
 	kfree(sport->irq_tx_name);
 out_r:
 	free_irq(sport->irq_rx, port);
+out_r_name:
 	kfree(sport->irq_rx_name);
 out_f:
 	free_irq(sport->irq_fault, port);
+out_f_name:
 	kfree(sport->irq_fault_name);
 out_disable_clk:
 	clk_disable_unprepare(sport->clk);

-- 
Git-157)


