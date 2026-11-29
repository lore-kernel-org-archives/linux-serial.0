Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980510;
	b=txTlXhVLZbqfIrmEPb3zrhvUsESJ78c205pys5U5g3V04jxOx0g8Evb2NycCbVgHfGLz
	 SqNJ9xUfnCIy6kG1qGvS+clb9bG5/aml6AsrO8qeBNdHZ2pDNBMHc8su2bjCpqfV00kAL
	 9OVu8gn4b69uwMqcKAKmCdfB8XGn5PGZWeOuYLsThCMYclv+2F0Ke4LGT6of57iGFf8AX
	 0LV8FpUTpXv0BCIGNSPgw6fNDakUPH7AWvB541iA54XxILK9SB6Ae3r6PHQleD8fgUIZ6
	 aDsqqMQCz3j/Ua8puyafTkRKtkfL2VpmpGIn2OwBxIf7Mj8zWiByw00WxMui3BUfC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2B2WZsTlKYVs1fKMEGT/AHDuxdpoaHfj1b+mtMSiRf0=;
	b=PfOLHVPe4yDAuqIZoW1Diyg5abhNIXBcri9uARdmk+rn9O9t5NjRq9asGO7jUJPVFGJp
	 SOe6LAdoBc4BJf3tKQDOZshC3RaRxbYNuu23eqmMC7fP8Srw9hg/s+uzvTtCicFdhIp7b
	 IiZ6opFt1Is0z/rorLaWhEdL9FkqHkHW80KbcHmJ71D7VBIQiaTBOZ8NFvdry+vbYCI7y
	 E48m8xJ7/Fu7JXB8LQcUz46YXs1M+zQV0V/vKHqEIbGY4kM4WeYxfb6XW8k8ciR5XKpyS
	 xbb5sg66wUG4amjPLp46nHAvA+68d8KdetgYeLPI0Sda/JWVUZfVq4kJhMbca5ubHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM2YKSLH;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87483606A323
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 19:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87483606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM2YKSLH
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ace304021eso94446921fa.2
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 11:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980508; x=1796585308; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2B2WZsTlKYVs1fKMEGT/AHDuxdpoaHfj1b+mtMSiRf0=;
        b=jM2YKSLHHlI1mO7aOBqI1PpuKDM4r/Dg8D6vqsQ4Bv+uVmtyEv9XzCyajeIh5p6tvh
         cH++mpRAI3ohpGG+BB7fRE4kOGfRWbpNgHj7P85O172t3QT1RBtTCdoKkR2FU/zEObty
         re0LUKKpNPHg9RVDD54V3O7VJ8ZXKlUxDYTtUtt8ndr9E6vRWFOTRk8E4wCEUA0hk+qA
         W9b3Ok/vwKNahMhbFa7qj4gKNbhQ+iSL4NMNMUqvzmIgGGBMxAmPS5phjdBdX2zHqROH
         t1pYNYerAOjC+fA3iCeq1zixoAhusGNo95sGNo+2jofIuOwOoVFFBwnEAJJ8mMQ5vwKA
         0pcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980508; x=1796585308;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2B2WZsTlKYVs1fKMEGT/AHDuxdpoaHfj1b+mtMSiRf0=;
        b=lE0uGrXoWcnwbR9jjU966BIQXt/ITLm5Tufz4rwYS0RZTKgF1lx/bacRQSR3lGdvAS
         Ro63zUnPV2Goiv5LlizJOZXpQ+Yw9ci1m8YgjpiCddP3d0O8QtmCqHxncGlgMw3+/Mlh
         KMQq0p44efAo4kFeUJkuwEqMpBk+ANEeCN8KewaAApQ1HeAcBWNBghNfxV8DUMj2sCg9
         D3hXaxYF89c+8nXnpb39o030RqZHCEjD0FYg24frSxYDRL/sDinQdl0YuUtD9cv8fWgy
         WoGruVTi68nIXYzEp8eO3iScwAMGGTO2CQmkv+LLjqDZzpY276k4OvLoiS/jyIdDkCDa
         9Alg==
X-Forwarded-Encrypted: i=1; AL+hErEPxG8ZaL9dD7fwJiiGn/Mu2wG/gLsIp7XK+eD108eiUYKC6GlpPBlJUsBWprDfrIfssA9yOt7jurfip1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ac94lKeUE1U8n+eEiiMZ1N/xap6mNiLcL02JjJCQ2AcA/G0x0
	Kvl2zv37Z6HuUB1sDnl1eOPI7TTNfSNpIGTyvXdARz+VG8T4O2x43OXd
X-Gm-Gg: AZFdTZfkDzJChT7vu0opN5CqQj8xERO/OKT5A8Gl+ZaMlgF1QRd7CpeS/M+j0eVfw9i
	O8W0tpVlgJ9lnRCatRMiyK6Ol3Fz3924NnWGec7Nn9qyN7dYmgbLzeqBZvwWvfH8uZ+G70jik79
	4wr+XqzwOJGEGKkWXCRJajs/Vlfjqe9u21x3GIg/iEQeUYuVl+jGuKOuSDOjOA2JYL4NtJPeh4E
	l7SFerBEInXbYvWEaMGOJOjUfwI+32K2L4beIgXdUwYP6Y8ap1hY/VAANTJCDYJaCNlskZZS7HA
	LfuQ+rqyA2c0abMlkfpOFSaXLDNm1uKmuG20fy+LbY21JRrb7ObmP3phc253AR+TDeHYBR3GL/A
	kBcn+s8utGSYO/8RB5BJ0KggGRB3t5ljLEHecyO8TIwaedvcssgwJFKywJGI6695RozzjmGiL40
	RHVlxbsANdTYULC9Wco0ZmEGJFMV5mc4XnMxmjKafSWTQ8dtVPUcoTzwEg3ZVWSDsQnOB2Pukzv
	E+ukg91hg16Qpdy6u5cmWv6FBCK+U8nqVh3dw7NQBUoL5B4TRqu9tg0h38silPlh/Kfy6MkLXBt
	R1buijec7lEMYBlp5vekdG/EtV582g==
X-Received: by 2002:a05:6512:61aa:b0:5c1:4dbb:9fbe with SMTP id 2adb3069b0e04-5c1bc806a4emr8600482e87.47.1795980507633;
        Sun, 29 Nov 2026 11:28:27 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:28:27 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [PATCH] serial: 8250_omap: Abort probe on runtime resume failure
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033550.2.3869535799399729825.pattern-ext-056.4@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On AM335x, a TI sysc module clock timeout can leave the UART's
parent suspended and cause pm_runtime_get_sync() to fail during
probe. The driver ignores the error and reads UART_OMAP_MVER while
the UART is still suspended, which can lead to incorrect
revision-dependent setup.

Return negative resume errors through the existing unwind, which
balances the usage reference acquired by pm_runtime_get_sync().
Disable runtime PM before flushing QoS work so PM callbacks cannot
queue more work after the flush. Undo wakeup setup on probe failure.

Source review, x86-64 driver
object builds with CONFIG_PM enabled and disabled, checkpatch, and
 git diff --check passed. No runtime or hardware reproduction was
performed.

Fixes: 61929cf0169d ("tty: serial: Add 8250-core based omap driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f1253327..53f9cc29c21ee 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1537,7 +1537,9 @@ static int omap8250_probe(struct platform_device *pdev)
 	if (!of_get_available_child_count(pdev->dev.of_node))
 		pm_runtime_set_autosuspend_delay(&pdev->dev, -1);
 
-	pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_get_sync(&pdev->dev);
+	if (ret < 0)
+		goto err;
 
 	omap_serial_fill_features_erratas(&up, priv);
 	up.port.handle_irq = omap8250_no_handle_irq;
@@ -1610,9 +1612,10 @@ static int omap8250_probe(struct platform_device *pdev)
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
-	flush_work(&priv->qos_work);
 	pm_runtime_disable(&pdev->dev);
+	flush_work(&priv->qos_work);
 	cpu_latency_qos_remove_request(&priv->pm_qos_request);
+	device_init_wakeup(&pdev->dev, false);
 	return ret;
 }
 
-- 
2.34.1
