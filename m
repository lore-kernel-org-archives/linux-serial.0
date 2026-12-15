Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321658;
	b=KlWY0vCaUIDMymo7k4zC1n6lFXjNRcuH3weKKjnAkH4TB0w+AgoSQfaPfboxrTjFeu6i
	 DGowpE5UT8z4R42T2CNLK9Dttrdkme8UtWRSnhBP8PGIfBoTH194xe94n0t3SeF9q+Qv3
	 54n54mv09wFIL+Mpueb6+pz00NA0hnsMKHzSACDPqdqyqh+Zuog4ZpykBvOpDo1CaPofU
	 g0u4cI0ES6QAByYNCSqsWWeNFmnyod9yB9Tzy11D/rXCOqG+A4/bHq7aHZnoRKjlC/b7A
	 uxwvdSGNg943tn0OsbtRisZ6gUkK76FIv6v//Y2ysrfd5vnN4rPj68gSD61Q7daty9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
	b=Ij8lKhlVMtggdJEgBepLhy6JuOVwIvK6ktHhmHs5ArN7bzSf3mbXrxojKSXYg0TiT2Ek
	 6baPS63rJMU89ibLjYbXpe9UlEqfRFErsOF+Qh41NSceRam4NsU0gOU96Suxj4MmfQZO3
	 da/SUCnhR+IIXrarxB2xtGxQjTSDPBXAs5jG6qFrCAhPraxqLUF2Owz80sIs7dz6oIOMF
	 EYo4EQ4MEdDjZQYZbHRAgCGrGdIpj0OmWYkFPHSmxn5AMjJ7prmnJB9wQu4sUSl6orXXU
	 Tzf2ijGwct+c41PjcDys+lSnxQFm5YhvpS3zt7ZiEUFMqoXPAID8HUQmIT0Rx5j6thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMuLaI1;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7C260A381C
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7C260A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMuLaI1
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dfc4c7511so229989eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321657; x=1797926457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
        b=ggMuLaI1j/Ttd/3aTly+m7Ja1qT3NVIsIi0Brq6B+iP2YQKcz8HA3FLDVd2OZ92jsO
         6RPjduGOKUZPVcJE6B3uahw6cnkxcEx7XsqURjahihD0raSV9Ta+cflw50881zr99AWT
         UHEqZ5xXaLmBNRFg12ewzFMqWoC65c1heEdj6M0//o550tOl430i1IzNaOrzDX/3dSjl
         yA/niSbH/Nd0k6g02i1YzBuvg8yQrLKrydlwU7KtcGZ9oOzEGePtCPXyJdLM9wktc3T2
         ybMha+KzWB2pq+quwDEgVEEjProq5Gnwe4C5H+FNfRYoGZph+8ffVHWCaYFATPq2TGvw
         vYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321657; x=1797926457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
        b=svdqlqRuj5vbZchpQchgbZtu56lo3hmFPyYCLaogrz4jKg4dTKzIXUGGp+RxuNJHRe
         FwtAzuKCds3oj4RMRByZr8hL8F/Ib8S3EGitTus6DzneXGuwHn1kPQizXxYjYR6OpP0u
         QTEuGDpkI8eqKKLFhRC2MSfJwro7GCV7qE3bj22NE/9IPMhYMyoRGBOn5Cow2Tyht7j4
         ocCN2Tk6Ik9NnYJG02VmfarEVMPZ0PXAEMyn5mHWN+0n0tHddBUAixFzw3f+Cnx3TYuq
         tr6N4DV8V1petfr6hmM77XKJWiZRYnqHia3UB2goGuAUpCdscM+zuHJ78lnGTL2dox04
         HKfg==
X-Gm-Message-State: APuU4Z8BW98CLopUfa3UX6s8ofyIXQ7CcjYjB4ScB6HvZYlFcj18M9Pc
	u0ZmlK870VoNqO5kXmfmO1yXzizrafYF/vXdloC9FIPHla8lHi+zNzUnWNyFyWWULr0=
X-Gm-Gg: AZFdTZegZ/blkDjquqdHj0QuVjHZrIUP8Vg4TnvPTE0L25SPlwOEKk/MrPmk0I9SbNo
	BooAdSKSIjyk7Nhe0DYDOie7a83fQpgkawY7NlK6gevxkqrUVgpNfwREcWlAIStNZdIOo8fPKI0
	EHipU2Jayt96YfS+H6MW/tFSWafxmtGHuh/O8tstolhsnRMhVzXcAsAD69g9G8lMzmuNo3L0GEK
	pyFEKTI13xFaI9udQgMdR4UCVNr/Zo/lkJyWSRfdjUbka9DbnrGBULKs0+3OG58QD1WcmoeDDlv
	ueXoAK7pcbhgMSrAYDQTam0jhxeHLyN6ElE8JsBlvlNQ+6z8IRPHNWynK4JPG4vuI2BjjdU0kA0
	0rRaUUCXjoUZYHWf3sbP2lY4GYZoZ90nizuojAE5hBi/etdz9r79xMXtviTTtMMW8Gtm3A6DdOF
	aXAEOjIjTk1AY867Qsh+Yby1b2L9YDWCN1RFY38p9ResfnsdNwDInupp9H1sgy9KFkSvHFqX11Y
	ZTJXuZyXYZ2rriOnGWzM+2n196VTpjZFnjvB2Eir6ZBl5/6a0hFumosrkfbFWzSAo90vn3RJDo2
	rQxuaA7RUve7ucDN3OsNWTDKJgF8AQPGpf2kTIwXEdSo10omcIYDAWpVqBxZzawOMo+rpk6Mgjs
	jFmh/zB90ojhCFuVYvrJrpEf/3pl0NNT7nQ2ee/Lo0JsNzbf7FGu1pT7pIbHv5ojEiREDFmtY87
	69wt2N18k7j/u+lOeKoD9WabAzedigJXlwo506AyI/XMoP9Gd5ZAHA8oAYjsflhu/ToSCzihhHS
	sI2
X-Received: by 2002:a05:6820:1621:b0:719:d9b:d750 with SMTP id 006d021491bc7-71dba789080mr1029502eaf.38.1797321657348;
        Tue, 15 Dec 2026 00:00:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:37 -0700
Subject: [PATCH 12/16] serial: 8250_omap: let serial core shut down the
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-12-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
index 21e3626a576d..351db98bacbc 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1631,16 +1631,13 @@ static int omap8250_probe(struct platform_device *pdev)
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

