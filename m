Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388021;
	b=YVoemegdS0G9AmRDq5k47y7kapulAuUmE9ic6/CqiXGsJH4TXNDg0eYnqFWVMudxfZaX
	 fNEzfpJGJqpzI1sbpa6zoJ4Y1pbxtzjYBi9Pzj2tjAJx3iGDBbJ5QFrX8FzMEItaFfMmN
	 wcMiY0cZf+4n8mzp84CnxMpEWZyk9+xX4vaLFY5K9XsbuXfZRLHn2kTwVGWNILROBSHH9
	 MSSMVS/EKUvvTbfg930Id15M+1NOukh7hzs6fGI08qLt14ctkS8yvQGp0+pQWc6fXlfkf
	 JwTUYgbhrnXbFlPfiwNk7eMPTa2/ezxCZzN0ARN2KA0Qwe4cIiJhBNCl3ZZWFzGZfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
	b=1ebWWs/HDTR7XkJ91+tOoD8F3WxcxFUJ0BJc/r/LhYezMNRS0gusOaJrpNY5RS1XbaxL
	 F+XM8GInDe02C8n7e9jpJ8tPwhX9PQkwEg7rcguySRko7r9Q6W2O+NLOl8nCFng+3ElHT
	 t/LCQR0ET8ygLscMTMfXYwe8y1Zv1YkaZpurf6YAGviSH9+nY44VGiMt7etm5ggrfiLOC
	 PiFZJkG/oYti6+Eo5BFZJWeb/Y9IQAvDXqDE23gLQLm/Q26gO2Lkru+areDbjvplN51KP
	 OVC9P9s43ap2xocRElvFtJfO+QOZubHxnKn0ZkU2u4HMFupiQzcmXg8wN1apVd0FNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gty9KrZu;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1405606A331
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1405606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gty9KrZu
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-483d290f398so730597fac.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388019; x=1797992819; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
        b=gty9KrZuyK+G0b5m5aTUNMVhtwCXg858v3k/MS/BTdJNulU7i5EtSijOcFprtk31va
         UijkibJObUrrMqFXBUAGz1QlsMoNgceciuBS3B4WZJjmEKg4wMWyZizvSu2FDcQ9KIyt
         9K2PX4SMH3WcM+HhRvi+inBuFW1+Dnn1eN6g4iiazhdGor+SQtwKSv+GO/BJq4/3UxXh
         YO4/jGfHleeiOVau23TAJkkzr78ngIflvyNWklyte2rsUSY+OLNXq4XUn0ZSfXRsyuAh
         juHkNM/Sn9H49LQ2ZRPw5iccnuYTKNz5P/6nN9NdUAGDALgSguTRveQJvTyhmh677Lfo
         4K8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388019; x=1797992819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tai/xynr8H3NblZRsXJ0m8bT2Hi37Fp4ZIsHG2cyMJQ=;
        b=F9BIbD0CI/ry6og5q/SL4KpyIXRs0hDXqkE++WW+ViLf4yiiXC7tdGye9rgenCc3dV
         uMwX7zbxcWtU4HtvnvH8XZLzZe4eKC9pVgwvM1QxZYGsPWFrnRh3FvC4AohuoOjF/tS/
         UKOflnOJAbGbVoRgq4JsLFoxmBWIxQcPKdLn7aYyHdjnPnqe+ijYqAtyCN6MrVOfub+6
         LZmHAhpJUHtqNjzmwm7x3Fku7Kq847caievdb4Yln4LKMM5gAWUu8tlILpmkVTYgH29U
         pxKuaxsEQZyCIYqoHXRqufSYX0brnOlIT6WfHz1YNW0jWPJefy0pnjj6MDUbPrjJNW4L
         2P0A==
X-Gm-Message-State: AB4q+uEz75kg7ciGPFh9TLuzK38cFRhTm9RHXIcb/C/korIM8InRyHy/
	FdTPO688YW5Xxy/OxWnI3wkpqoEll4fEIiTs2Wvfk7WL5jYHVEFOfN5B
X-Gm-Gg: AZFdTZfsApYLReq+TCBAK0DNFITZ/chEmaXOkkkijvWR5dyarQUYk/OhkOt/1U824r+
	SYL3X+tIWga+aDke4aMIDJSK7/wHuWIf3ofnujjSun2kqXvANKLGh9bL9CnBeTcJw1EJcZhKE4a
	mJcyTE2+y1v2UPrWbcoTZ37P0J6xn42kdeeybiHXx/c64W1cXs6nnpa432z/K398Oeuj6jbx8D/
	9JsAI+LyAxqmk6REaQNpyE6twZfaBASdUuGvQcMwHalXcz6aQllJGoeM0F5ztX/ldjb/kzUN4oM
	eyaG7zDMFmC+RIapg3ssa9mFAX0Ka74EFhYQbdzMbgWzchWrKeV4Egs0O1zXQY/fiaSh+cmgefO
	TRP22PK5VJd5lQHo4/ATg6X/afGXr+Xd7X9Gy15AGIvg1Kcjbyt3tvHqgqE5Ja4RCu3hcXaSflW
	03sawH+jupSaiAdCHCHSJI0mpF4IpKYRfJeUGgZcELasaqk1tewzrV5HOzF+Vds3pjvxdQTUjgI
	FovOzg0PgsgH+MCTWTipPpdOFPnazxVUT82dDmOtnwNdRez6utkvRssSkQm1qwXswpzLnhdk5PM
	kH1qX/T4SgnJK3JiQ546uwslfxaONPextoC61G6Gon96X1DtWNEeANRBAbhOME8/ix5c4Tzk9dP
	DZlp8uAMu0W+IRiMFewxNAe/JfPsmc02/QM1HcToJF6w2jEgyNTMloNSIDyByCr2esyZ5DkDf3D
	ubURWroTK/iosVCfU5AxCArXVH77jqubDuVcOt1nCFvZ42Y+fNOgeyiPwIENul/R7i3NZ1FVusu
	M4=
X-Received: by 2002:a05:6820:7615:b0:71c:6017:a019 with SMTP id 006d021491bc7-71f6fd3e7b3mr897707eaf.82.1797388019499;
        Tue, 15 Dec 2026 18:26:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:49 -0700
Subject: [PATCH v2 12/16] serial: 8250_omap: let serial core shut down the
 port on removal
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-12-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>
X-Mailer: b4 0.17-dev

Removing an OMAP UART during its first open can release partially
initialized DMA channels. The remove callback calls omap_8250_shutdown()
directly, outside the TTY port mutex that protects startup. An open
port can also go through shutdown again during unregistration.

Let serial8250_unregister_port() handle shutdown under the port mutex.
The direct call was needed for consoles, which stay initialized on
last close. Since commit 810d467c11f0 ("serial: core: shut down
initialized port on removal"), serial core handles those too.

Fixes: db86bb6ed497 ("serial: 8250: omap: Shut down on remove for console uart")
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 73c9a3a5964c..b9321cc3af61 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1629,16 +1629,13 @@ static int omap8250_probe(struct platform_device *pdev)
 static void omap8250_remove(struct platform_device *pdev)
 {
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
-	struct uart_8250_port *up;
 	int err;
 
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
 
-	up = priv->uport;
-	omap_8250_shutdown(&up->port);
-	serial8250_unregister_port(up);
+	serial8250_unregister_port(priv->uport);
 	priv->uport = NULL;
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);

-- 
2.53.0

