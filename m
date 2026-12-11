Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012846;
	b=G/oZ2HZbpBv287TMmhyplz+HJQl4XlU5qhBOgqE3O+NPUvgOyal4+HU+HYp27a3p4DgI
	 0ZOB9JJdQtX6QoCi3YhRkf+CX/yNmwRU8JmcInSFA2mM1K3u4eZey05g/MNlULuT5xP39
	 IEZmghW7JWsFjAYEHijQbaCrczIeKsjVOBnkFlH0jFpUPdR7uMVHv5oYYF3dq1saLJBS3
	 ag1gNxVbDDaPbFPghVJqlcEbNi5+kYNHBM+I3sGsYWTvGjwdE9msNdkVZGxLQ4BOfAtKQ
	 wcFE0yg0K/YzBlrifq5iORBJKEjhr3p8NfCFdZkLlQCzR1DS20MwGtUQcKqLuXgzQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=HLEzQeBgEauMTieVvcudvQ+h4IhBRT3eGE/XFrdcgINSFLoi2WNhfYGgA14DVDnuDtsv
	 owYiPJZ9pzATE1G/ZoO5w4zATMyyd/+YNvevmb9kHDtuvSTA8pI1ELgYPExP5s4X6NMCD
	 LTWQG18YBgDClXKX2WTvXmsl1v1NcL0w4uSytOY/CNXJdSnzlQ0tBm2auNBrqNMQqa0Am
	 iw0KDDrdZhAIHcf1ATyt2CcPXWAY62HkVwdkJRrstjo0Pnab1v2gjr3bAoEbtNls6OAvd
	 YD798q40/p3pVVW2T5q26P/HCa9n61HLNqd+p3XJMnWkmZ4aQmAJFFIAs18SL1ztv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AE6606A6BA
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AE6606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643e92736eso663011a34.1
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012845; x=1797617645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=PcdP2Ixe2jS87hjhTfzwqtkZip0AP+Czo/noeaYUqEDwJSrAFSTDLtHfCt/8+/MKRO
         6Dk9cDf3Vn87xSrCA8MG+kPocTqReSN2tkFw73k8vyisZ94Pv+pKZVlK01AbQxiNtyRa
         3LKxxNKwmuWtBRKJWLIXkBwp1O6dwLFqw4GRvKq465gj6De8y2v3vDgpP/RVQkH/J45U
         DYIYVjR/sSofdMeOXVuT6UUxtzxvBPd3ud72HHJg7g1WdeesghIptrLGfZ0ppqZAdW6p
         6Imhj1mvJcFXMu3Dhqq911DV5nUpwCJtpRkmzm6xFh7xabty6byhUvOkJMwcEk6RC0Im
         2bMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012845; x=1797617645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=PYV9kny6X2O/9MjmOxXnXDXsEk52nR7UR/2h54OyV7E2KVtsD/P41L9/qq8djUNpHg
         3stWyhjJSp1IstF4qy/OvDP3Iex06ATVcRoahxdh+He/4cyEFC7XdroVPljdJn7+7TWy
         mpg9BIYLCBhxubPvXZBiEm5/106Jjfm4MvjkiosnAE1zq1ZbyCNq1xr6hnaBI65dBPRS
         jl2sXX21G0TL/Wn2pUa5YkCysZ0VtJu8XaOybiKsMyz+XGwShfIrzCxKUZ1FypU+6eQV
         cqY3C6qOf23u2aNd6eGOm5NrBQ7IrdKltFNB+2UPvrSPiQUNGCsxHfW8oYGRTa5yrHtt
         bzKA==
X-Forwarded-Encrypted: i=1; AL+hErHKLh8BM9rgkbrZS1c0bgheJcoccl59T0aq96jI2kVPX+gwyE6kjQBLiG/xv/xXcGwHjIz27Ky4p8ZSvQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kIwpp2XzX0zvYKbjkrNAJykxpICdZt2HLPjj3bVW2bnLkwctN
	YA6HVKYbWZOpZTBpzyTYgz1Bcd+GHM4aXVLEEtyaWQZGXXJskC0Jk9b1
X-Gm-Gg: AZFdTZcooAOSei47EiJnYagQ0lCyPQmqG4jSj7dz6HAVeB2jT2Axb0c/5DaVuHd77SZ
	yHlGMACpu4IZnUg2HqPqtDf+dFXgf5ySBIP5lHhRlyVMxwpqHDQb2zRvlInBjN+D3+fFvyGtv7q
	FKkv+Lq5gBvzhQ1aHDBhjpFcEei4qdmqqxIrlSZnjmbg5fkxaGvJq3OngZ3F0HR3iKQmO8K8elt
	YrJ/yXiNdXX4J6gFEZQ6xE4SDLkoHBfBHH+G+xb58zax3UMi63o8vXfWWNtc/ATrYLuesg4W93V
	S8R7cCLyBk4AD9aiIrRKZYKD74Y9TEGTr9qqMZCO8DobSmKuHKOlGHdo+BJnEjO5eBLyqrlRZx5
	cgXndgB+qu00ILI2Ou///+Gv14ALwU33iZ2/fqiRi3TNJ1GT0mv3UUIbt0Or/77Qfw+hwbS9Hjr
	1z46FhZkYgj/kVNkUQdsXpPcTzm2vYb2Ma9BJi8RnuDwU/8uuiu1PqdKHfosxprBUts6X/NLiUz
	GWwV+BCpQVapUhW53EXniAoRMLYWE0VjLLpLsUm9YOBqsEzl/D+KYa8pl43IIiK8Z3Kslm4PzE3
	Dn7aexH3wi1w+ITXUGudna6nAvCHE7pSbo8g5j3kRvr1p1u1i2GLNgLZVvvsfuw9ZEP3esFG795
	qhxS8IF8zkipapCgWiO/YX0RlVqWr/ClILpgCjidC4mxQftAvOqrK9QadwIYtAvLm0oqoptjFrA
	iBm6eOkfy7FI8OE5qUasinhFQwX2x62Y9KHOzBya/Nb8nuWVscQvq5dzmLtFGJGZ0bb3JCLxkBW
	Hk=
X-Received: by 2002:a05:6830:25d4:b0:85f:ee8:26c1 with SMTP id 46e09a7af769-8645bf78f13mr4364254a34.22.1797012844731;
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:56 -0700
Subject: [PATCH v12 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-5-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
index cb882a388e02..15fd4647bb6f 100644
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

