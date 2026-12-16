Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391756;
	b=MftZOY8Q2z3MmvsSheitPy84kiPrbX7tjUJo3Uosm/1JDDOfqhfVpZvDxnHHETYkHXIb
	 kwBsOhofDv8LwuH2BTg04XaatAqe9MXd9XwzsqdWGWFlfpYCv2Rs8wrcoAwbgMHQyVaDC
	 VYkA954GYcF2RGH86mWciswva0iwH9WVrVoI00FMHrZAOl97QXTFNt4Ge9WjiM9XHLW1g
	 xVeSoWeFH5BPzPQNOe91XVB9cUxrWyGtvKnWUnbasnN6A+aiz8bpDqLuSqM1yW7a6Dit2
	 sXaBkK5HzXA0ywivXIFS8QNsLkNYQdFNoMUIn4smIIhVlE59AmpXMQGWW3l3+r5Cksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
	b=vdBneX+jAQ2TYdOR0QBbnMNdb1g2DArpTQWJQpTMOav3ZclAmjnTFAiLyAegWNGciSwa
	 tHbTTo3b/FeJVYzXaUnQwtPyjQEbglP7bW8uQ3jRZb7FjL9x4LPrzkl4F5lzzsResunHR
	 MTlqn35ebCGEIOnp4jRHrzKkOoqNErBhxfQXg3k54HLaR+z32bakiKjUCfZrBvygk8U+D
	 rTfx7Yp7dyKseGPvzyMx/8fdY2FYGmZxmREjeBkI4MhwUQyXi1QRP0G3Bkqphssx157u5
	 KVn896Go1nnDdViRkOv5ruooMGjQ/Dj+TkbYW2IAc2ms1ntbLa0O6JCvCleLUT7JZow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sCA/eN9n";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0AF606A6A3
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0AF606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCA/eN9n
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8651abf0325so886911a34.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391755; x=1797996555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=sCA/eN9nBHfOq+66N1ChbwYaeI36XPaDb/np7Xk/yKJ3VspfgJfj9XaGRJhtcB7WxB
         1b2SnMd9bgixzgLsDMPqcYmVaLuqe18WSYSTooDSZFopWsDOtxxnsIeC6ZSZUAgkhybB
         ABdmdejEl09MpfqFa99uIPDmlnbYTKg7XiSJM3cAMTv04vhnA6LZLHWGPPEnmaPOCPAc
         AmOh18vCZf2rfOLm0T6jm5GK0SYumkHE5TKuqzGN3LbKjjPrLtnnm1bn/sLcmWAJ0lLh
         ovJuDs/l+fpGGaf50O3ma7f61jrkfRYnivPD+qqdafLgEpdZOxP+8p/02inZT+2an+y0
         nTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391755; x=1797996555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcLuYeZiuxSQWMOR/omD+YFzdgqbeLDOQFN1OX1KvTg=;
        b=BS0pWK8lGQKAMlEtsbkcybRzf8TLgdWUzdkcNo3tDmt0r4LlCGE2up5qA3I2MsNQJU
         NPbvgKuWBDbr2pvBxSxRJn5XioY97IOtXbYy7xo9hp2gv4Pn2NWUbqW46FwEajzJpJVv
         BGFItu3QijaKAEbRiA6953vmfDYrPyH04O7vpOJ8LlKSfhWyFoLoNxX8b3VilD9ir6Kc
         3BAZXDtcLJU/oSM9GcBv/Z96pRfxFKPJwUEoH7oZ2361TNsSiuwdPJS7SrdVDOCQS27z
         WzXXLePH3r/1ek8BqPXMpUzP1DIR2uk9XO4huxfmekuRzW/hyTAjn0Z2f/tak+YHsTo+
         kkxg==
X-Forwarded-Encrypted: i=1; AL+hErHfbQER0NcNAd8onV1VboESr4gY9Uu1MkUX5ndgaiqzRlvzGnRzURARNxoTl2sL5wbl6nMzUclxhkFYYfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+41wk2oJ/KzbWvpcW97u430u8qaPpsdVSNcsFYRPboJo/aOm
	VVs7eFYADviqs+fyDNNUjnSlFuVUFTFwONF0RkPHHdxla/4od7ZLz11a
X-Gm-Gg: AZFdTZcgkRn73a2uCSUaFtgk0UiT/7B1J1tpANvBbwdrEXMl7gHvDPGsH+K+l3EjWxa
	DqloFxw4ZDjiyJMjsHixdFStabyWbab0ijzUNm5SAPherw/BP4whVPJZgsws3+Vueq8BncyqrHJ
	uyw5LAX4a8KN4JML7hDGVfIltn5veI5ndkUkaS7V7IVRNLtBM9E0uNx8HXOE37Go3KtwvfqAgzJ
	cmWPQh6595Euzie3RCfZ1V6uq5onDRKCV3XachJfup6D0hlVQsUCrs84BhA63goqC222tLZBF5b
	ue3p3fDoqoUMCh0XbNCxrdjnaNWaHUudNwcIjKdbkSv4tXwOhlbXZUvwyFIx6VQdU1xlNZGNMjv
	Lh6bQJo2uAd8l/gvqdh6P9wXijFQXf6g/NxlImrTZGoYv3UMGQSJVHhMJF8oD0hEbrh+d/UlTVZ
	LDrARcJsrK0i1u7RTPF2+xaiOuTgyv13NXtDpc/F+3G5Z8BvE5IVTJGlGxONwa/Rf1BoJZ1AIGG
	NtbN/bRjspl/N5ZPRY3bWrTEoDrj9M1y1Fxz1EzniL9jwdkdzoPu+/b0xy80mFVa38K9VpWWfjT
	mgeTpu88Ty4IbDKB5A3vFYe5IzA94Fa6ZBjsS9yH+CdWCEHKq0OgfnpVr6oxW4o+MorIfuLWp3O
	aQBlG9obCYyg9L6YptEKAVTZi2+M20DDeFkQ90d0uIOUJeJOBkn6GV27oDdaBpreiJ9JJm2KKhK
	sSWkgpR73EoB+MCL2FfWCJCl/D84ABf7m6oUZ8ByMK8ZW50sRoo0Y15S2vUcJL1vdhPPEOmotyd
	6Y=
X-Received: by 2002:a05:6830:2b24:b0:864:50df:c3f2 with SMTP id 46e09a7af769-8661c7c71cbmr870226a34.0.1797391754931;
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:04 -0700
Subject: [PATCH v14 07/13] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-7-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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
index 9aefdd227251..dc50ad3cf816 100644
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
 
@@ -3153,8 +3154,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

