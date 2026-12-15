Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321646;
	b=RU6mP5VSO5w1U6U6MjVpE2C1u0T1lKGL2yP4j45uQRCLZ2dSWrfyU3OrLr3SwGw8q1YJ
	 0vWHN2Ew8JLYgbKF9swTgpVonG37v2Hpdl6XDht5bTZ5KnX5HQVSi74xtqo7bkUDGpIjd
	 +y3/xBn90Y3ozdg2TLcIBLxyLiQZQQV1t6NXMzz4JUI79r48XUU32DTDucthJ/GqzDl9a
	 9amMHfMT9t5pa8Z8aN6ZYccy72m66nSZPJ0S5TDHLVnRvWaWSCykyicgwpjl4qDxx9wtc
	 gmEoTm/VJSl9D2cDSYiokLCvXh4r8ud2bzDH2CpFnc4HqON8o9aQ57Jl78CInv4gfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
	b=iipzI7yO4mgBbciw9Od8TFgQihUmJj37J88935KoIFCYoTGpi6Bhc9DFwBbCcD5dHP6O
	 l1VAOCP2lJxbf32SwNly+qCLfHaAm6KTEmRTwtGmjuhHg5yxcO/aNfSCwgRTIb9WN+PHg
	 U07nuOge1Ch/EicuqEXdPiKNx07WMt+ySIe8h4KkzdaEsb2ANO3W8Qx6xjzBojy+6SFs9
	 1jaeM6xik8hSwpzZHCChkxrI8VYJ3B89YvWXpk6W3+g9Omno6aDVfTC5PV8vg+4eqBuH3
	 9XSkSIp8wqGRh8ssRury7fyCxGDd6UtjZg8vWJbT6w2BhYZqPNH2APG8J6LXB8/mT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5oqrpz;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5896A606A33B
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5896A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5oqrpz
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86448194350so220144a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321645; x=1797926445; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
        b=Gu5oqrpz3LnTKnIJdBvPXJFklRUZVLxNXYtT4gfKN6CMwPVvo/ghaIpuAmfcMVYAlX
         JpGfdHK0Id1vIV3odi2TDtliMJ0Xr8nngXwtkYpCxmgheLCcRxmYPz17fvdk5Jp5lVk4
         r7qJXi22T0qa7qjuDqI/906hi+CcXQgUNgLNO2vyhKfXuSWN0m9pZeszxqwNlaIO9ZKi
         Ej9SVnw8e8MFff5IXNn2Y2JJIIwpeZ44px7ZXMcr3R62y2NiK491yNcheru1aP1uwHKg
         yhcqWZyr8ojoscqYeP15V6PvpJzXpwpZ7l1fILkCiWqUCuti7uPANGdemApUxSszD+EL
         y8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321645; x=1797926445;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
        b=MgRu5G6/qe4h/HuGCreeB2YZd3lrjRrk19sz4+PNOCyL2hJcPdxW6LPm/vf409LatM
         xOF9bGn98EAVYgiw9CEvkITyI/JgOySBFZ348xtqXKjMKrYnziCAdaGJBS4X1ZkD75qR
         cordelq38L9EXyDO1IuzzhX04WwJoRjQohZCsHLkY+ARxWegehQfhtC3XxVt5YYp76ff
         IuOknekr14cQ9HTM9clebM95zPeK/OEbSvr8ITNlxiqWWT4yIPQfql3Mbn+HiaA9qejR
         RKDmsg+rka9QZ8rHXGs6u5w0qavnEwabIV+FJoGGZVHts1p9SzdaFrQkXs5e1kW++Q+i
         /2aA==
X-Gm-Message-State: APuU4Z8Rjh6XDeRrHp3D918mewZpoZ2HEKbYsOp3+rpfqy+DHwQyIoiE
	HH2/EazHpjeuBNJvK3wPUNoFmDv0w/ix8dtf2n9ZK85wBtPcruTaMGTO
X-Gm-Gg: AZFdTZdI4OPMr3gsHJC4L5plczRG2ACY2rjPB4C/V5W8LG+GYcCZsfRdZvH+cHo8QPM
	qhTptFbe5fR1dkAof7dDoUUicXjZiH3eEWB61NZcsy6VAcAXqcInq+8qO51i5XtvSJTv1V4P8Bg
	pmzE6cysCp55XWsa5g0iivlR9jpMFcZDgToJp/RWT/pkZcb7nZl4CPjt/KDjkC+kU/u8/Zmkbav
	83bIq1ZcX6fdymK5tN2sucHUEaP/WFqc9x0B8756bc+VmQbLNv1YOJMB1STuXUcCh5bXKEQDVAG
	6DIUyMQnukyjWUyyg7ezM1CqkT+Lssrjh4fvWVgU4QVyodDl79U504lFtbqaWY+p2sG4XY9yL+j
	keqVyIpdvfASAEgyZbk816IroCy/JuohZCgj6ifIL0i0rs4BnDrt9zmMxo/7lkDNeaVzI/+yazK
	J3u2lyRrSHTIZhuBAcAVPKxXJC/zVI6PN8Kz4jXpJiTNNsAS4PwEVYzDsLh508Xwz/Ef62BkPNU
	pLv4tQI1EstX8qrtJzXDM0jiFQV2OEO92UdGCUIpLB+nHRgM/oGk7NNHNCw+juXzyXo2z4XbZMe
	oUiy4IDzeOQndGRqS6nn3bLh8U4mnGk/DaZLqAvl8sSyvZkf0Sv6KKcYF3dWWkbS8/REjptn9QV
	lcztE/YbI7gY2+BVb5vdFQZUUemgKBBqA2MwPjnoXUbe5Lw7zqpKleQXyR/jpPXyM92IBFurYmd
	K7mLavMdkSujo9Aw4VLto/Mn3pqLQH1rvQOnhp5mEIS/fmnshYVSchrWi65EwX1oY2VswBrCXJz
	OMQ
X-Received: by 2002:a05:6820:16ac:b0:71b:d16e:d91a with SMTP id 006d021491bc7-71c62514eeamr7888770eaf.76.1797321643828;
        Tue, 15 Dec 2026 00:00:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:26 -0700
Subject: [PATCH 01/16] serial: 8250: clear divisor callbacks when removing
 a port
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-1-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver unregisters its UART, a baud rate change on the
replacement legacy port can still call the removed driver's divisor
callbacks. The driver may already have released its private data or
unloaded its module.

serial8250_unregister_port() keeps the port slot and normally registers
it again as a legacy port. Clear both divisor callbacks after removing
the old port so the legacy port uses the generic divisor operations.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..b5debc2b8c06 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -948,6 +948,8 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
+	uart->port.get_divisor = NULL;
+	uart->port.set_divisor = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

