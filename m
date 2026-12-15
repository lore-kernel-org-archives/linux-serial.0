Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321650;
	b=hU52WSEnRa037BA19vSlNB6e56lFn/JjpDea4v5nbCCjvI/BGJwUctoXTaR1vj7bOf+K
	 d6aGiI93jittaiy/cLmqMVf+AcPP99vf7uPraeBVAWi6GMDAYDz5hTS/Bwk+aPToZ8nhv
	 bt2Hk0JDz16lT87A3gYebuql1zUpoUx0O3OM0XT44QnItjLYBLKIXbp8rm/TRdRiio2Kx
	 gMfgWZOCVEv7jUjcVUixi1AKnHJvvjGpDBrwEWRdN74kL4ShiFf19KegrbDOd9IiR1yHh
	 Julo7fkCUmW4MA3pgO0ROimTZEVCbPROcXguEsEZue13QdMNVAgieZVVMtRIi6F/EVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
	b=TNo92qP3JGnkD+LMt2Z3ag2BTj5Obu/RJ1i5TGaQrSCgX2xBI2RWxuY8QM0ln/LPI8O+
	 /O/cYCmAQ1GPXoi7IyOxxiMgVCrI9Ftm0e2XrLWhC+RcPdQCmVWd826a9ymY9VM4BlDhp
	 z9/n0JBbMEliWCWQS+HUJT7bVN7dVIvLZ8p50EFx2RellKZL2+MUQtuUn8KFdYcQtyesG
	 8C2pUtro4EmDeDYxcuuERE0wiFhdUFs0zOeWOi15NRCGOqXJriTcF88rFc3rOV+oml6FU
	 mRcwjn/XgIoOR4ynwGYwCUS1hrvDaYZKhK6l6KdN/TeHGmiEhRxZd6XVB6q3NhiY/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfYTvZb0;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549B606A6AE
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C549B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfYTvZb0
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71dff013abaso61890eaf.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321649; x=1797926449; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
        b=jfYTvZb0Ueph63GBXHx92LV/oOZAdKsL3k8WYqYjOYBRl9i7lWLcvi+D/UHtJ7TNe8
         sbaz1wrurdTcVd1dWy+gICZtmNQzcPAqHCu5BmLE0hKc0xWznJkCc7pK4aRkNlYF7wJ/
         Aao5ASgfnBSLRHU7JeGyJhd8ZXISzRLmBzqaPN4eLSEysFBEOeFKDhB3nLfnL9HG//Cd
         ss+dlYgpQmtNPDPxUkB2LHyWpMRuFkCpZQKVR0EjD5B/yciQMpVO20v5rIybrfDylS3q
         Zc+eCgvuzekMX64CGLwBFpN+AqDEMZeJxsa5CelNLJDhX1ATlDQ1JTSd6XMbuhTfvnSl
         ROlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321649; x=1797926449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
        b=b6/58EQCDrNkCpcCGfQkxcdcoK2TgDI5B+YW1z+w9wjFKKa8tcszLtPISWSLZ0Nis6
         J3zE8rKgiIXiV2iuppckwIirw3yEW3/TWz5cH8kShSyk8lWJmVq8PxFtxe8HedNXjU20
         oqtyxIN+oWWwPeLrOKBdo5oO9NUrePmFFZssd5g6SmKlaY1AE+2It7ZcEsFS3Q2aDCVX
         giuHIaYs77gMPqU8wUulUSG25myJ7hjIfI8QBA67BrnOxHe0LJpEdeQWiJGf07OobTLE
         5rz8aorU5DxYTAOvNs/qJAJGAAltiTIRp7I7P0Lxan7OanXTajgzIGROvyVwEFO6W7zS
         jcNA==
X-Gm-Message-State: APuU4Z+Aezbm9S0/+90faK+mryUqYQpcqihGLc4xNTo5zPi9pIBLI0Fk
	5JBENQpj6K/X7Z6bkMjZo5OHXXnt0sWMlQzC8zduJsA5u/WUWByu57Dt
X-Gm-Gg: AZFdTZfxnxRM1k5R1DzBL/8XhY1tMHA++eOQZty6KLds426EKUUe+bthcOsPzXq7kJi
	opKbBUjvhD0wyL3tuiA1cTpgwAUYeKvI5vC60eACP1EO9zRGn+bUm/uhA7/sBukahEw/SVdo134
	XGivEMHpkS2CyXkHkiC0BOGp16Z9ru1oJnn+uyEdHa5VvWfWoEdaNTCAK6eo8WWM8I3m4UDNcR3
	luh2ekaA2Vf6owbB581gzPDwJqn+KiVUY3V++MCg2P2J5Un2KUuAW9TxSWxNL6X1LdF/kXwNn13
	vJP0CWq9hoRos0WuoaOVKEq4yvga4AUWT8hLsW9keUsQ/fk8wapM19GBi71yHgnbNA4PmIELo3B
	FBMp4lSitmVu0yKvr9Aob7P4mtsGAnTRioxjPX6Js835Vsp7nzc15qlLGp+kJQZnQ4O5xWZcsph
	+QRAUduT+Q10v2i0LaxEVirLl0I+K3oBlRgIFk7cpPTKunDbhqLNiMITkqx3IVukA/oMNoHedQg
	S9Xx2mCC82Ja8mM9esGhER/0+2u1kEcdDYAeJRuDW5CThv6TJHqOanDs8tKeXGqQxuTxgRpLkRp
	pF72eNzq7as4EYRIw7LIl5lEOF1NGtEzH+sgt0QWB51iQrDZWVrB5LFlvTOvk82NC21n4D3JfVJ
	+YPKBxtS47Lj62On70z/S2SBmGXX66QmBb5RfNto9qJq983FIPv0cU/P8HT20rVSrX2FgzFIHVJ
	IRB0dKJcD5IPSyXly4ngpu1qDsP5Cg1g80XKUyjqXYiUP+EOJo+I5Ma/oz9NKWQyKL4ODOlDEkm
	AQl
X-Received: by 2002:a05:6820:628:b0:71b:82fc:ad97 with SMTP id 006d021491bc7-71c623ca455mr8486228eaf.54.1797321648634;
        Tue, 15 Dec 2026 00:00:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:30 -0700
Subject: [PATCH 05/16] serial: 8250: replace both RX trigger callbacks on
 registration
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-5-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a port over a matching slot, rx_trig_bytes
can invoke the old driver's callbacks with the new port's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
then replaces only the callbacks supplied by the new driver, leaving
any others in the slot.

Copy both callbacks even when NULL, so that the generic handlers are
used for operations the new driver does not override.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f47a31dd58d4..78ce89668474 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -821,10 +821,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.set_mctrl = up->port.set_mctrl;
 	uart->port.get_divisor = up->port.get_divisor;
 	uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)

-- 
2.53.0

