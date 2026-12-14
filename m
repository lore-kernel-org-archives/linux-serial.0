Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237752;
	b=nYNHuvuWPPRNiYcQ9SS7k7FxG6B5+ALDDQUPgQHkbHRUdUY2K0/IHGZYQqXt8N8LyhWh
	 rC99pLCF0jGhWGiVfnt9h1HNtRH7RL8ThhOo4Sutx6o4mKojE6vYQWow0JByOtb+WzspQ
	 8EUPg3cgs9ojQxi47BLoi4jUWsyfiaOfySKX2e1eckoU9avxDtHKs/kzlD8+TGWfAZ/G+
	 UVLzNUw1So7eXBi7OwudApvgRyNEDSJvPVb0bou82ZtUILc9GgUIPtk/i8enJxWrqp/06
	 +XEGBFUSQTn6j6bvJZirZA6VGYamjPkdypfgvwHlljJ0mOHFXfsPNhkVKeOvdapA7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
	b=kDJLmgbID7MQCsRjZHTha/EeotXjCBWQFJC+I2rtFf+X3IcKgTMv6MBKxNeX2DGSyYNj
	 z0jtdwoC1tRqfApAwajgRXFFmMuQgMShVy2ZqDHtG4Okk987XTLrAcy89jFutY6EWTrfU
	 Y+DilZcqxRW6FAuCPdadw304tqZq0pjGc6cmiOyuW5JrqqV+sUVMZKDdRnNmFwslA75h7
	 nEF4+hrAchTM/pj2NICQnEBQb5LtH8ddHQ9x/YIeB4C5+mS1HndAeFduYJfZOhNUrVy9S
	 T0feyyUrPhzR4i95SdoM3JTf1ibURHH1b3JXSGCCs1LycfnF2L3brViAZvdx4mU2QwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347B3606A6A0
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347B3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ucgma1tx
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-702fd86d674so3969317eaf.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237751; x=1797842551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=Ucgma1txTu9qaqf5EaD/OZgFBYkg7bmNGlzkhpJrmYvYaW6oXckhgoJhXoBCRzAL4r
         Ary2pW9MdiOpsqZplzFXFPBZMzWEs36mGs7dUh39T32/6GO4vO1zWsZXSNA+B3gpKTBX
         /HFt3p7jJ7xk/c/I6iXNB3RM8ipnSERQL1uYn7+hIaMeaOPFS9/6KYgC9V6fWhDhrD0J
         c33ZRNQGpC0Pq8DviE3S0v3Nm0PuQO2nKQTy3ArFW0P81SCo77M1Ni8GK5Ewbopjbhho
         lhj4cyHteMb6JDm7cpPZr0b3FCEsi7V55kuGYtl23Dnxm3Zf7y6peq2u5kfs0k/pN3gX
         W95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237751; x=1797842551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=uSnOmsIcEGkSBoKFlVwEiEcPNBa94N+TAtwPcd0j4kIeOndb1Scdwmq+59fLe+8oOM
         7V5fRNx7wnIA8+8TJ0MNygBn3X/LIzUynsVPkcGHv8LKg5XqFyivhbMcclHaS5EXLsRR
         S12ZYMI87Ywaz5CZydWCNOlzXYjqc5n4qCOz8TwB0IjyPv1mBrf8KUP8ahH5HE6UEBmR
         1sKSfd07H9O9VJksqCI3+8tTkUIQ/TGEgV7QPsoEGAuI4BaIV19T4EwcYpgX8mxjO2s5
         i7nRV28xJGvfgTyJqownqwnIRVUDmnBMFL5RWeGlLaaMU8YJU3KpHDcwFiB5+5JylaBF
         LK1w==
X-Forwarded-Encrypted: i=1; AL+hErEKEUq8T7Xi5zHF3OXzKws+CJF4oiM1fUFHusTozgY64Iapn1CeB7EOiaHZBwxU/YpoVFoJq+1WVJdshQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dXnEGMNR7Jcoo8UPblETqBq5T91qLW0vjTV0suI6b5nqbADCo
	fxTdxkoBISzK4y26153DyJJOXPBmHPSWSKbzFLcihadxrXB8KoGRqCdA
X-Gm-Gg: AZFdTZdxexVSwfOkiUcrujYra7kM9fPBkSSNkr4+WUG8IJC8Sp7hU+RBYTJcBED4kRo
	1hWBwGkLmABQWjkgt456pKFidLIsrggflC+AEZuVRJXyoM7vTevED5UKSrNrI0PWzbgmXFqgMpR
	CRQmqRbE7WAx2wt8CwDBOYRD0icMRE56uO8mkB26Rmg+dTwGEcLit3TIaMsGwswKgMac2jJ9Hi4
	shtra7M+tCYOlfd1DoLLCXkmy30rfYzp77hChKu6CYKYTeiBrK5xppq0ncRMx/0BdVmKeJ7LA/T
	n2ylVuyxY0J1IGkB6m09ruISIQ4vB9sUmlMIhqVk++cSfLIuAMm8n8mfBw+rsGv8Vm56vCzRwMV
	1/7urkpNHkC3xf1/AB4lxWJHqo3KxGS453D1ibOw472kdI/I6Hf+JpYh2tgVQq5gFXB4i8uDufq
	fR5aupbsbScja8BDMXHVjygiU2pCI3hSSxB+qF3kmxpjoG3AWkIZvsySM4AfLF0tUZA8oueWdq1
	bIOZcu6Y7xS4bpGNZu8FyaBEGBwM1NcjfHtum+rB8EHcSIgkqEETxeUhEfZAKUuBB+aHOQEEK1D
	fdch2vi0SLSox1iCQJGrUDix6iXQYJ5n+r8dX3GWoBIuZCRQKwo+L4TKKBfXWtKjLWFa2gOxzrq
	egMLe64GqKid+lXokxPAiVBTaDzPoCiQ5Ate4OWAu3kXq+sQKbx9croi1LcPUKt/xycUNAHgTPj
	nkamr0uloakHHdrC1q5ojfXhMtgzMd+T0qnaiPuulz8sT1UoKbzjpcCKOtuff0GiEm2qiHFwYK6
	QkK
X-Received: by 2002:a05:6820:60a:b0:71b:89ce:baea with SMTP id 006d021491bc7-71c623c1f33mr5510069eaf.38.1797237751149;
        Mon, 14 Dec 2026 00:42:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:21 -0700
Subject: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..d01e756cb521 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

