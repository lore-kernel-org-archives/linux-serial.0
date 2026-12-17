Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533926;
	b=jh2Tee0nRfICOz0byOIPbMhkVyF68ekI7n3Clu71y0xV3+ocUuMpWUNgStKe80Btof54
	 EkrSXkiurGWG6ZEYQs5lVXVcbGP07m3tgLpf0qAO66lQWikgMb2cne3IsnE8uVfhZESlK
	 AzR+sBhx9sE19IjUXk3loVDvLMf80EvDXIkulvCmK4NP89ytwPLIbB4BwsQ3ubS1mYxq7
	 QEYnHfS+h/5mV6hITVHtGi3PQkN/gGNLCnGJiCH5iKXUjTdlSD8CLmqJOcS6/dgxhim2I
	 YLKuNf6GgkUAE3l3ojJksRE34XjmX0OaBqJGLmykfJ0nu/UZhTK9ULm8Ru+eSuS1Lcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
	b=rEOWV9Za4qOYQwnChaM+/zLYF6A9kDC0gb4+Xg/Y3Ex+idyTJxQ19YVyUjRU+vP59Y0e
	 n3KegNQynVnMZd/lsTMTa4hOH0PcHom34uJwzIBzaPOzYGCZztqK7YXSXczGRmtXA1Uzt
	 x9HZnbh0IyAPDj0y826XlsJlW1r+pU7z83RTUeHyGuLKe+SG5B/27YcO4YC8AXDa8dmrZ
	 cS37ZHNOuztrhL6V1JChghDmMT+QyxsZp8N4GzShAXRKxPE83YRda0cIuaHqBHkzEGxgz
	 4muNKrrziBQdvQTFH9AsgaVfVwNepHWIk/HELmjrYytOklfCQlw/OPjtFeJDS/isHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6JaMqrG;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C377B606A33B
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C377B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6JaMqrG
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8479f46ecd8so431282a34.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533925; x=1798138725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=L6JaMqrGxe43z+/U7xY5olMPd9jkWGi4lDMTVGZqvfKjUZiJ7uiXH1LgbEBVJGE3Op
         Dp8BvIy1m63ylSbwg4aklRP0RFSSK5h+F3id8358ZwAEh4I68rAlAtfDxqJrBseziKFa
         mA7Umbcn9nLsona9zn0RFsvyg9VOXVXZzYSLGcp4cXRGNQLj9Jp8NholjyUHUbOjtc+m
         4kUyXkb08xaaVthBZlOczslA+R0vrVE/WzDuqU8VXefwA4mEsr48tOHWgmTrSlKXFQDt
         Zciy4ZjRml73JAkQ77yeWzY6Z/a/Or1SoszBPssJSMNkhomiZiQKo73FeOboJlAGXUGK
         z3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533925; x=1798138725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=IWwFd8/hZkstr1+WUatFi5mkl0KosT368JCEXsCF9qtigWOfkCdy1xfKoQTVasrX3y
         83AJRFAONu8c1l0/KzeI+iCK1sD2YXKripFh7knhCA4svtyBm37JJcSueXTCRlS0rXKJ
         ClSGuArGHnuzzObUMMGbt6IuFkD+IVoklCWBf4/CEMNCFc2m+ovgfhWjlD0aPyAixx+i
         qmN8p99z4UXNvQtBOUskb0kj0XtZWpZp58juPZhX+qm5u7aJ8KYS9QArJHVq9kAg4RT+
         Ggqf+SAMF6wo32jcvA/dsoxEEyVZ/X+WToikgKpVWxuD/uBQAZTYA2qFr20NKnsysiYf
         T8tA==
X-Forwarded-Encrypted: i=1; AL+hErFY0d9zJ5UIpjFMs8IAVYNMxBUMDPYhD9U0je2T55CQKcvK2J0wC5z83Pxz0SafSq6MqvxowduvVHMMuhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjbB0XGaloFeI4PYd/xt2Pj2pO/oJb6uQ39I7y9Pl6/GA5Swhl
	C4AzHmS6eW8dQSqaZhVWmW00H2zh8E/RDEDlqLZBU6uKFFYLbiuaWhGo
X-Gm-Gg: AZFdTZdSTI4PpGftlwVoWJipySQ/BaQoda2X1ZmpTWG1NBy2bUc4Aphz2QnJtQa81pX
	5rYQDmpLuKZuEnDI7xafCHamzny+ibKl/yIy5YWsQQ6ktn7zTyyIAxNjlwbQQkXc9ff/Dum/pzw
	zGBOrbPs97ouV/H8NbRwl/F/NYONKArE2FTAzooJbdfS4aza7TGHyxtbdbx9NcUBt7EZyUObuZG
	+UE+USKkH3bLSCwy9IZylzn/kEGSMNcoZeManlK6abdRKO1Fafh6GgpkPKtJbs3I0KfLl4PoeHm
	E4xTr7HsXKZA4OmUopPEGML5BbWslKmAWY38QMBDXhG/XVW9E2upp7UvK5AsDS/945wE6y1DPyx
	DaV2eLAIVGaaXH83eYGBY24czM4NwZdNhGUZY9JBfgUHvwnA/8g1zGLiekolx4XANhC9TOQ3z9U
	kmBpsScLsiNXQketmaUb5c+onw/aC7ZhRzOJ/i5YydKT07MDgnvv3WHR669vC+X7IOufBq9rOiD
	ScNuHe9FZ/6y9zeif8589TLAAbJkoQ+pDnX4Pu2uxbm5RGJop6qsoK+O00QjxU4qTNIbvHrX9mk
	0eVNwpNY7cyXPmftfPGnWPZFquIiZ22euEx2Lxt6txBNZa8dsIKlfH85F28irNyfhUwzibJ7CCl
	mZwCvtbTpLh23ZdtJscLcZiasnajTrbAonvfKuNSjRQ+NSCPxPkzrq6ee68H+ubxudcPVCyXmzd
	nDvzJprWkkGTzDQXfXncng/+ASGW+/NH7DVQPdqwA1lYzRrAgt2C5ISa9xFSQrTuhCdbrNXkM1I
	tpHmiZNNe8WDqjS4czWWfhL
X-Received: by 2002:a05:6830:44a6:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866304ab077mr2150345a34.26.1797533924667;
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:35 -0700
Subject: [PATCH v15 04/12] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-4-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 791100b3001c..5647ea54d585 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3120,7 +3120,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3152,8 +3153,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

