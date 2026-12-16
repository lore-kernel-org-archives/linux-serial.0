Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388010;
	b=wofqNhD2BEtx1KqLNgUl7ldhh8a2b0Uz/Ye6KFhuyIVxlUoNHSH9tKuRcnJK7cDE2iUo
	 lFf0l66E/+TGBG5xChez+i8deMTykfodqFtARU2TYgJqY45DbTQ9TPEfgOpkyGZX5tiDa
	 zcnJNcX0/glywTNmutXpkIvAtXKlnPESc0v1Rn3gPEgI1x1YI1x2NhDxl+Ibpm6o+JcLL
	 xVlfKjoBxjbwNNEAFfvS2P7V1EwoAGzrq4P23wuoFgw8+kMKNtov3NpwqIYAvzNOthPMi
	 9C3cxBOFn98Q5t158E7A+fqHzkwsMN7VzuCNWnIB1AECoDf0xEzKbCbVRq22eqFqcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
	b=vjTYow1OwVXfZXc3vn336ghHXBH0jSv0/HR5V9PNM32j0l4SThJ3WnnXXEsDZWQa/3bB
	 OGReG0Llvp/gY6CS5ifWy8LBitdaSlGUadlkqTc3AWxJgVBj6Gz0meaKir7aNiPNHMHVu
	 9oKdpyIghMWp8YexI02LgDqYabwXPe5M6KBFBIfQLz28DaleMpmgSGPTKU0cbJL0BmBf/
	 16jd+Wh55HdOHFom0VGvohoPI1+EmySFGRBeu9VyZHA3FvPxW+WlnNXvS4R5OFfC7eSoM
	 gmslNx9KFefiLurXViUYXqsXOhPPSTESkE9CaDXgeISgBGaXwNnUbDjpyoHzf9kVWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehVl+kcN;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E95606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehVl+kcN
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8643e92736eso919204a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388009; x=1797992809; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
        b=ehVl+kcN1/LGq4oWiccuKqKA66Rd9XlksCYnDM05/zw0LoIw+eeN4lFZRNO518VB1g
         cNY0MsEr0KYEGj4aayMVGr6N7318zkWsxyDZI0Anjxn3JfEJlPOOj8k+jS1Q2vAAoTQz
         OYJ07Teht8WUk6tqdxIkupKXoITddGu5un09pvISwuTWJb9V04z0gOGaKQUU9/zSBDI1
         rd7nqis3ytKYVvLfPzc7zgeOvZ1oR+UJntxetXdEXlIkM2i7ou/MnfdmepbwJn/o7TNE
         xNRPmuCyJe2GB/wD6d1bEUmhAvvjE/Ay2gYoq9Jp3FudhDtNSeRUa2lPGT7pWsXqh+qh
         vzdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388009; x=1797992809;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QnLYXJDk4P0alloezZ6WRhqx4rqAvpK/5QMUGKRifD8=;
        b=ym0oQCFDYNIRKfF0XMAmMSXMuJVznRSn/kK25Oh5NJNvVs8UYPAJj/RlKjdSWTzFVU
         TBH4tfnpe1m5VIQ7vps5KlBLMTjzsqVxIY8eEww4zTbBmP/3C7R98Q5353XwZLWPlkBF
         4AGmBipJ6IEt7olnoCzqFrk/vqWTc/bnvegWHI2f4imKNla/jbOwVDLLnxcCZ/PECxzL
         LQ6tSMadhDDgUYz0hPr1u38kbjAeLJQoLN+IexxjXJp3z+xdr6dAwXz4nQ+Jt3+vtJ1+
         XCncjS5IAn/TPqllWfamZ/ZE+UcxEkvbclDRDhS31IU00AU1RiLBfnuMuCDZOGhNadUZ
         Gt8A==
X-Gm-Message-State: AB4q+uGS2P7Y/owHtLzuaoDS4N5OXot7qXyXVdzkOvNfeSSQ3+I2GA+j
	EYS7oMUfWMaZaytkZoy9Z8ghfL7XiVJvMr1ojgq3TR/jNgltpBn/TT5d
X-Gm-Gg: AZFdTZeiPeWE2HWC7+0J6GIXRblEOwFq2pT57yFDu0Vm7/3WCsG08SI8n4umHmEtBcT
	TJ+UEQaseXgxMBQn/HgiX5S0XLf+HyqRKRyU8KmlVHvCEcFX1n5chRDdFCJ/yE2dybLH3SpRZvj
	mu2AepbJcGZytkvHGjUBlnoQwkjcmI37/TkZPL03NkYFyb2NPzDVOUHNK8pt7y+jAs4vrlzAx52
	pUDqDtpgbRs7zueGHdiL4EcNViOR+JITj2iW/KMtseJQkjAZ2Pt+zM3bjisPKD//m77z2OVUzYZ
	XVaO6vkItH68IM8uSOKNX3eJZ7rdvHGBvwGysM0exvmHx+Jy0XhrwDKn1/6/pDm631v9/M68BWQ
	L5HRIbC3e0H7TjTk2hOQ2eMRrTilNVs8Gtafqbuavky1QyJ3yGEc7Dlvt3iVfyT33dweNxbcy/F
	aUTvrC2Kpi/CPBuFwe0wGE35NhNUubPTV3n81EZCQjJLWtX/6hd5RDvlWMozoWuqSxoeYzweMzJ
	99uN/1B1luBJVN0OgGDQohIcj57LsWnac5ppzOA4kRiGLvVj7mk9sUDHtlrn3R7gZyEkwP5+m+r
	hxGB/9FMYV9NoGr9OsEsEBBsTot0iMN36devZHPZVfsVY1nC5i1wbFnL0R/oxRIEsrQm/a5RKS1
	3OEggLq+H9m20MA3jAw7E9L9v7zgg9qQC4RaF8+EYUNLy0UZBDKJHuxr67DVOxVAcIk6GhOUbwG
	v7CvIwUgp0dvvocqzlh+xMdYpJ81bze5mIiEoem98MDIEYkc9mv/bHSmKpiwEALy+4U2wRHgPkh
	HA=
X-Received: by 2002:a05:6830:2684:b0:864:4b22:cfff with SMTP id 46e09a7af769-86619749dcfmr1482601a34.30.1797388009333;
        Tue, 15 Dec 2026 18:26:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:38 -0700
Subject: [PATCH v2 01/16] serial: 8250: clear divisor callbacks when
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-1-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
index ff6a28f612e1..a3bf906e4c4a 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -960,6 +960,8 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
+	uart->port.get_divisor = NULL;
+	uart->port.set_divisor = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

