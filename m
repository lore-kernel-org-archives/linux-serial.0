Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380154;
	b=leqtLLDDJ82ImPu+e84d2LujgtvkE9R4rEG3J3jNy3Y7U3kbPeWLNHAHditQ8j1/bFOE
	 rlMTCmBaRsgJKMNPivo55/QZ5mPa7eAiAG5jaZoP7WEfV+yJWwTW+dIrU/Fn6rdptCfqG
	 8aX20shQ00NcZBobVaUU6JsflrYV/Dsq7LhP3f7bTHf55wNYFaRJ6IFGueQMdMPsqjLyu
	 eUHoJUTqNZ4xPeKhtLJfRuvG/1Nrk2Pf6Sa8fwqV9pDvAbJiPRZxvUV9Ty5MYRxPeOy/f
	 dul1i9KXsOx7u5PKiNGzSg7kmRKCK0v1q4T5V5jF5MomBFuDO50qFDbmnN8G2GEKOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
	b=fUEVTwPhjsaAr0SbD1qKWZyYjkh8suD43Cxvb9csXhcQKukfWmx9XWQzGNxia6d3uxVC
	 oEawIeQaTKj4dAqFhgm2EO6H0+46+TMDBZm6b9tzqno79OSdkH7nH3Rd8yu4DXcYe8p1b
	 pe53jueOoDxIe/ZaOtnxQxv7RvFVuOtR64DAq7pKy/SR5h2IIeLWKWMCe5A+yMQV0lu04
	 x2YeO7GgoMF2a2+MsawyYgA8Ywvk6Mw6MMfLVKQJ28fvreCTiXC+PP9AiI4Z6k8stVxa+
	 Gmt2jSBc4JTT7hR0UuG7g5F/TTsCkt1z78eKaUiGJ+ZfhQJRkXlsghovDa4ky2AKNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A323160A2600
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A323160A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-843cf077f10so1194726a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380153; x=1796984953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=cXBKru4XlmldNbX34y7dOQbPTMPdpTfQAHT20gM2Bs9lE9oxnf4M7Wg1Dv5AjrXC3H
         APl7McLGbcaLtawMWMBqCRuC8+NLFJI+wSh6nsqbZ7pJiVpyzQrZQUWuoaXOolVqXY3c
         TsAOgUjPhDxE7KVFRtqSd26PB8psf3cDm2YPlKG1/C3lzBUR5gZ39KAJUKHoWKQlZtk4
         U7AdGfll3A4ZHd3CsEUgqsD9Sde4mhojoIiVf4GXnAo51SEdD0J3R1iy6oRUoU+NyhtC
         I5Fzo3wI3vsT9+gi0cgbs4FcmBjAqVvGUUNvx8EcIp+Qw11OefPts/12/lPS+/JObeX+
         mGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380153; x=1796984953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=zbBocpsvd46YT6x12DM4IbGw6GjeBlyLtk8nzpAYnjaC3eF8oqsvZIzu/l0eFFYso5
         MraipyyytMS1oa9KUHSbbU5ayzDfAFJ+rVX3GZxmpFyZcRddhj0NYVgaCPJ+AZhzcDZh
         kt6aJ5Mc27yFUgO0ZF3x+TZ/FEQDec2355FtXcCwLA8hDCH/xSCaDF5wsOFUyKf/rst4
         fqPfV5zHeq23NXtgNHl6xyOwSK8XZVhHHKk75tRbK7cPF8T+u213SJojJv3PnTfODdD0
         6BP8TpFX595lovERR+EtUyRK3fTDeqCDpdZFlt9RJbvqn3ee43T4E5rh5Cyf786ZiTfg
         WfMQ==
X-Forwarded-Encrypted: i=1; AL+hErF4nlojSPzFJdGB0UIzjWDgPGEGRWJR3WR2moC6v3aSRaGA1Vb9ZYXOG+/4E1yN6jJcFd8huj1Jzxz5RKs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wdxs7IHWqU8OVYGoom2C+vsuhma63MMrzCXVisie+1p00Ovc2
	i/kflQEUevufhdnkWObbFNkak7acThREg75fv20QDqxDmtSRD3CWg+iJ
X-Gm-Gg: AZFdTZdb5L6nhnkV9aVXvHsU3oLVJdArtZ0VMRWoUMspvZA9+EsqLocSzwbtmNT5RL1
	XbRr7PkXWJ+V4EwyQnH5R/BrV/72C5e09Hq34xbOH8VJq83K2Tt0jBDiEyIaA4LjRaP8QNZEPp2
	WoT+vgUF5MWcE8tEH6M3IWl4TmbBDxDopk0YziSSMb098Ub5ETS2ju5+jIKk+p4f2hTyJkxVYds
	AumxJPb94wlIJEGo2lm8oJU1t9CmOEm22O8W2VPTiVpExeRitQ5YbkUGd3a/SMLMuhLa/hpGEen
	LSZtXn3OqP/kFc5sLENdVItbE5JO+bZk2nqkOOUx848bq0k0hjBEYZFVe2K8zvPkYDPs7S/jVYJ
	Ae48GEcrDqNrfahF++fUHO0lwvdrcD5d3HOguqa6DqAZPg9fMZ3IOy9afnLkjBXQ5uMEm94KkX2
	+cYjYVMrc+Hv7thL3heHSg1XuNC7Hzy8rx9seciPoLz9dehI7QeCL5NMpe9S+rDGZUL8fVjZp8i
	eA7k6vngPq5a/t61d8z6NlG9uXmKjRewYLMa044Hi9pmrInfG0PQCnpu7S7fpY5u7/HmSXZfrYK
	9v7jIIjQCGuv6wG5ieHK8rZRubJ2VWVf5wo/z99+GlUy66qke+bLXwpFO59SgI8HeWZtCeUaQuJ
	xJqLIasBJjq9gE8Elj47rVLIY1z59+swohbOnwLjwKwsOmGAC3cvcSVbxMLK79bIGND5yH/Kiyw
	gwumpzWTKJec6Puzd+XXzev1bBYqbCz/Pk90vMcB/aYXvVV9edTpVk6g==
X-Received: by 2002:a05:6830:a8b:b0:863:6af3:7c32 with SMTP id 46e09a7af769-863f89fb776mr1540834a34.29.1796380152723;
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:50 -0700
Subject: [PATCH v10 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-5-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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
index 73bc9e7ab703..d87e2b852c3c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3152,7 +3152,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

