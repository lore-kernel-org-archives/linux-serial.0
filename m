Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388014;
	b=QxHxVdsOVLJ0x6NCMl0c85Z5Ku0qHwT0rEl2M2gy/l6XyPLZNDtCRR3NuinOHgAMpWcI
	 n9yHSM0mBC+zDg7/NTuZb2gLSQEBcd7iibAjxhw4KnEVWY39ONyImdxBBHpTNaRo0revK
	 rC0y2JKRyFeL8pYE8sS6ns1PaVsG4fOkxiSNAq25dtV0u1I482J6vyGjWyM7oQiIprrqB
	 c70OJ786aPKp43rw6U76SI7s0YKzoH6uLsrJAKB0aeLGz9N6LT4BpnqSGxp4Mjz+7Lruw
	 U42ADxKKuB0CSV18IugwAqKtLp9mB+Rmg2o0xLJiac0UxSvY3PLOMB93A48lFe7U9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
	b=W98P9te8eccQROuk+xd6PTJ6La1J6JMDwQvXTbrDZ8JWQNEMfp3/XmYxtkcf2IG82Y9l
	 tAlMTYkHJoAA+zZt7ll+tFmiZFLVZfdIoGCLXUdu1CWT3X3k9Qdp/6q+mWMX1K2VS9Zr2
	 R7jwc5Gsp8KPZ+SEWZrmVzbbwgt7FDAWl5SG/KWDFhmG4WiGpXS2JOKn8Xr58LMsX0avG
	 2brjgIw8vtB3OpOsOvQjoUI8AkiyjrZURA14Kzm33daLbc5AAB4dD6PoYaUq3m4IZ/gbU
	 f+tOQCeucZ6BXTor6L98VbPZV2H1jb7coZuw/os2Y8q8ZSoZDeE/ilyr9CulyyYDecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9DTjEB;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0022A606A68C
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0022A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9DTjEB
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8649a16b503so775891a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388012; x=1797992812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
        b=hI9DTjEB/+FGb2bkYJ3nMwYj1EM/fzgpa4oVXbYSO4vlJkCT7t2gAp+4GPcs71dVBn
         +e95Qa4rU9XSKR62ucGTrHn1rLyYY81HTvc9eyVJsXQPMU0ZeWkADsKDLAVGapQvCSVu
         zuNVXIOCD6bnZvODUl51rPF83qcLvb3ElL3pcVSMUD1xrlI7eB0LV2nM75Qlq842UdAH
         H+Hki0aG2NieWw0j5TpAjnx9Ap6sybq/Re+Q/k89Ec/O6Wwhi7rIYPbA9Sl2etkYLhL+
         f1vUB2Bn2eap5dNneEKQhjuuK+s9o9+omb0VxyTbqoOi+uVJZ9THq53CbMUoB/Eq+k8N
         g0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388012; x=1797992812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
        b=sHa4GiPORGDrXhr8RydbmiJ8DrTMADs4hUTemNGOYPHu1N9AudlKR/HDXqiJiFahRd
         m5OP9JMkHK+WLSyZ29ci6IELMfw3zngL2bN7n7X8VRML+Gy1HgaTE/2IBe7NYYuz5H5H
         s7c0RGUF1tvhS3arllWLC7T9VG2+v3T1qmnlzM3m3Dj6TMcyTUEpKYTC6Zs/IQ1vSmK8
         yaseDuvsMEdHQ8Y2KNVY7nes7qjF51+hWpJEk9/ePoXskJMa1jYgUPmAmKXa1ZNhcuMq
         gnhU6l3qppbdtYVdso1pvUe+R+hodqqZtz7NeaSzke/FVLupBWy+pihLE8qGWqS+Yyak
         1Mmw==
X-Gm-Message-State: AB4q+uHLy66+qg9k2yKuoHGn9/WQKz33eqYmpcsoMtwkLUSz4EYS/hC9
	ipR1yuq918jxl5BjQHo7uUVoJzyZSk+ocZCNOiFWznBKdgYDE82l8Gjg
X-Gm-Gg: AZFdTZd1MjGB3JSOiGhrpzDgOvKhTVeMwUtahDxaMUzpD8SJlebw2qhQGG8apMe0nc7
	0rzt7albYUsmTEavVcPCZNzU4acwyeVmpuwZmcbvIoTMKKBl+KKqGcPadWITfhakMCBTGuTOlvr
	h9rpfu4mjYPpDQRPCXrtft4aP31SB6+QpEIuqbXoFOteudA+72tBhrJY+APWwwPnyRaCP5hTRER
	FEg6wKQWzFPIrc4WtyfXcxi2ChCx3KXPByZ+K45gEFwZoP9obtXU5TH93rNg6FkTzReGoeCeGX+
	ipfply4MBSPF9GeoCi/LJjNGS/LfuRmvom9VIszBNB9lPjNXi3/+k3qM8d00lB4RwS5i3ZvFDWT
	qBH3zon+HWWSomKW1W1YjEXmaeEOzvuWbpUlPTysn81foWSRGdi+8VHuTfK97GCseupUIKPSSCB
	KnOU3BMopabBJXibDftoFet9tNu2v3lp2U0MlXmj8RfQGQhix6AtcHqUSXXxkYmWQXc1NUt1H7x
	r0rozp3thremM4f0ABTZKaBZJnc5msQctgLTRB0A94d7m+VazVUmMpXOUtaK2X1i/JnhY1boOC1
	snCvqm225vxEM7QYTKSKf2aTKOCSNrvopNzbMKTir01jHlk6ZDluBltx565x7PvfzFKjWkJTgcu
	vD3RdvsGy70TyyEn4j1lnzRgyfIrULFfD+0LBlET7gbL+053xwRkIZq5gg2Bc8br8dxaupD3aB3
	SfV46w0loTKKbclRisOBVbdh9RSPjQAMbk+SaPhMEW3vvlNq2Y6iWFlRUbnHVEam+nC10pQlNcj
	XM=
X-Received: by 2002:a05:6830:4116:b0:829:8a9b:de79 with SMTP id 46e09a7af769-8661c9c8f74mr625781a34.4.1797388011998;
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:41 -0700
Subject: [PATCH v2 04/16] serial: 8250: clear RX trigger callbacks when
 removing a port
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-4-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver is unloaded, reading or writing rx_trig_bytes on the
replacement legacy port can call into freed module text. Accessing the
sysfs attribute does not require opening the port, and the FIFO checks
in the generic handlers do not guard calls to a driver's callbacks.

serial8250_unregister_port() normally re-registers the persistent slot
as an unknown legacy port. The slot retains its RX trigger callbacks
and sysfs attribute group.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 720906c65943..a052b0917dcd 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -960,6 +960,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

