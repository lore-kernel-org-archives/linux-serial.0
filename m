Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152775;
	b=FS1TXp/cdtw1BYHzD/ozkX1K//X8es8vqSI3QR5K/TPWsbowdWBscoAbnzQoMhRX1XHU
	 uGe83ZJlYE3T7MQ9H25mwt0i6w8HydYuZTlzDZYqMfzfSCRToSJbiQZWcTrftroMVjZAx
	 dosrI1yC/9H1EseGsUYi173ZyXPgzNEpVx9UEcZ8BR/0RpGrpzyF6QV78YaowEdQU6zBu
	 tNLZENJhVML1v8mYWXY7BkkptYUWFMkFShcV9fo5iz86InpKt71CfanhO8mnKcU+c/jxR
	 tUhzY7LyOsEj9hF6xo4YhEipEstc4h+Cf190VXE6ePTUh4jjPmxdVyoeQlzC7ljON/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ad2B80+VHVLVG6T5ZPCq4P/7pb3NXp7tVpECgs7vafs=;
	b=gmjLX+ldhM7k2H6yGzKZOgPyCheQIJv9r6ZYVWrRzuCGYdbVXIAe8/Y+5Lz30bpA38I5
	 +lBvM8QqfZjQiftc/HlwGMmOtvzPkPw4sXOc6gm/U9R8bZ7U779hMMn5zkwkK4amd+VKY
	 d+Tc6U0owB6Oc/C8XT4j+Eu+g127quiNavEKuu6HMzJjMoANz6Dm2kqR7kXsL2W3ZlaOX
	 eb7H6O6pdNmuxJuunIiqh6XQVT8xqVidMZ0N0wOGbXqFD9Ox+Ufaz0vw0vrOsQlKAdPsH
	 h7iXpzlam4lpJUFWBZeIGV2tkAdz1dVyZOpdbtTiprV03MozyIIBtbEss0njmqE4ZUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RKG/NprX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7FA606A31A;
	Tue,  1 Dec 2026 19:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKG/NprX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152775;
	b=hdHWFAwd+v9VAK5XNVMxX73+gV1yGgmO7KEzbVMRMYOXsY3j24JDuNfoclnnsUZx7mA/
	 6obeyLv5RcLzpeRsSiNvINhKwfjy1TD7EQ3aV1kaFRj29cif9Vmn68J+dyjgyUTNNxXnr
	 On72h7yufk8MvZkp3Kp8FkLiz/Kjci9GXZAs9H0ibtVaosgQ6DKEIt8EYmy7H7fAsKGzv
	 59H8PZctr4ep54qkEvCQ5pPd7zLID5ESsejLGoasoZX0qLtlkP5AE41EquDiniy+W1jcM
	 jgx49mP7LZ5VHnpTpGgL0kLvo+edwJm9+XH8Mb5EbdGT4e4nmYs2cAttW3PO64wpEvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ad2B80+VHVLVG6T5ZPCq4P/7pb3NXp7tVpECgs7vafs=;
	b=DfFDmLzdGgx2muPNmhTa0s9sjnY4M3jvnInn/LukdyvOhH8vVRQwLkVt6MGrosiyDChJ
	 KftXcs5H/qRJnGkrDxoy+X8qDzo4FH7zjtT0wytov/vgVw/ECSHAHpN0bCPPbTALT5AvV
	 ooO6mfzZUUUaatcteuqfihpPqimq2cG0xaKvBdS3UBxi3iynNHxO/HlpbrihDBLjoTykm
	 4QrIWM9q8oOmk1HBQ/ddhV7q8Ka5EmpJEqHR2Efetuyt2V6ht9f4FV5zQl4pj/DbW0DCa
	 IQg3ESpk+zHPUo3vZ5L6dtefvFVIDqXcyQ07Hv1S5JKqywq7hUme7bEVFOnA6x4ll/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF7EA1F0089B;
	Tue,  1 Dec 2026 19:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152775;
	bh=ad2B80+VHVLVG6T5ZPCq4P/7pb3NXp7tVpECgs7vafs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RKG/NprXZPh4gsejhTdIsF9I+B4uOcDCdBv6HHi56fCQzPJzEtZKGJ/LMzJ6xUut8
	 PJmxhTNe/Qrlz9X34TwRk+UycULJabezP8nRe0TYrPCbFaz1oHUXysFdHacH51k3AA
	 F49d5S90d9QRpyDnp+j8eEGRpvpZ+nc8QjIL/XSSniorm7NGfNXA69WArH4Q5Hy9ac
	 k43auqRVvH3eV18X47RgR+IaLq6UOQoDtrWrH/6hxko8bp4XG7OTj0NWNhCzXJBS1j
	 0cDB//oxPN1BsliEit09Ky77omsv0DNSVHh2uXgaz4s/VQCrlzLfkXtGbWbrD8UDzi
	 bb/o4QelYLtuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FE814EF5B;
	Tue,  1 Dec 2026 19:19:28 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:19:25 +0400
Subject: [PATCH] serial: uartlite: Resume the device before disabling the
 clock on remove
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
Message-Id: <20261201-uartlite-remove-clk-v1-1-bdffc49566f6@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJ7aIGrmJc4PBXRxDMtBASw
 t2tuvwW7+2UYIpEbbWTYdWk81TgThXJo5vuYO2Lydc+OF87XjrLo2aw4TWvYBkHbvoo3p1DDNJ
 QKd+GqNvvern+nZbbE5K/KzqODzpGw2V3AAAA
X-Change-ID: 20261201-uartlite-remove-clk-9dfc2176f6c9
To: Peter Korsgaard <jacmet@sunsite.dk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Chuhong Yuan <hslester96@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152767; l=1949;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=SiYugob5buVRGSePC5tkRYcOHpmzh/isNk6RlNLOlJQ=;
 b=vRZ+bADPbWdcynPLWZfhZ/CFtyqxmuha1swyrmUuKm2B5V3GZcFNG1xeH2zcrNMbQ9vmYqkxM
 +W1iyTOV4LvBrHW8RH2juEAJnTt/iiHYMekWZWvJGePHbI6s4z7ghxG
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ulite_runtime_suspend() disables the clock, and ulite_remove() calls
clk_disable_unprepare() without looking at the runtime PM state. A
port that is not a console and is not open is runtime suspended after
probe, so unbinding it disables the clock a second time and the clk
core warns "already disabled".

Take a runtime PM reference at the start of ulite_remove(), so the
clock is on when it is disabled and no runtime suspend can run during
the remove, and drop it after runtime PM is disabled.

Fixes: 6a7ce07d6cb7 ("tty: serial: uartlite: use clk_disable_unprepare to match clk_prepare_enable")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
ulite_remove() disables the clock even when the port is runtime
suspended and the clock is already off. The patch resumes the device
first.

I noticed this while reviewing a related fix in the same driver. With
the help of an AI coding assistant (Claude); I reviewed the analysis and
the fix. Compile-tested only, not tested on hardware.
---
 drivers/tty/serial/uartlite.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/uartlite.c b/drivers/tty/serial/uartlite.c
index b9a14dc2f2fd..993569d3432d 100644
--- a/drivers/tty/serial/uartlite.c
+++ b/drivers/tty/serial/uartlite.c
@@ -893,10 +893,12 @@ static void ulite_remove(struct platform_device *pdev)
 	struct uart_port *port = dev_get_drvdata(&pdev->dev);
 	struct uartlite_data *pdata = port->private_data;
 
+	pm_runtime_get_sync(&pdev->dev);
 	clk_disable_unprepare(pdata->clk);
 	ulite_release(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-uartlite-remove-clk-9dfc2176f6c9

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


