Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458861;
	b=fl9+KUhG9EvK1snZZWUrnxOXROBg7SBq/h3I540hUskM/NrsKQFmxRTpFt9CneCExaj8
	 BysvpSILn0H90I/o5gMmrqb/j0IeRNKDFBk4Ky+kHmH0J1zPBEE4pf1yz+GWr+ef0XJKZ
	 llRrOEevNjFdKcjYmt/cW9mr8pgmtLHYsqxu2tHDgWLgEVt4wXctKxaetr008EbmoQR/Z
	 7Iem1n5vKP++99TQZ9fO7gZ4hrf4cQOrCKe1gmNSarumXLviAwIl4pbe7mM4oMr3HgPCp
	 dOPaOTPgiVLJutbFfRqZd4XbTTCVM6byYCl+31uEZWjraDFmGrhV8kDxNnqaAn0Q0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
	b=Bh+244nawuQJz1BEt3IMNFOBskpD8iIHOqG6lRja3CA1GJz9U60YwzfPiqO2Bzhfk+m1
	 JhAwz/DSlKw3wyALRL2ipdpxgtBlJEi3IkSgvzxzbWfHViN+BJXSTfyetMD4zsTniES6u
	 flNdXyMhjxQb4N3glKua29omzqhLvLm5o4Pd8nsJ6vwk0jnPZuw7LsDrJEVT10Ry+RxDj
	 tDRq3L1Yce51gn7uVz1hzzxy33718py0uoxFEqKy/yIpIBG0HR+utMLeo4A0vLgFd23vT
	 9wCXQCsaHnLz0FKFR8usKhIU5Tg5edcQ9Zd201JMq7Pcg50A5usteAf2bICRbqa1zPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJEsZ0Ld;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF96606A330
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF96606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJEsZ0Ld
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5adf7eacdso74077c88.1
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458860; x=1797063660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=BJEsZ0LdyQnXgmJnUKkt0S2het5c0H9OeKooKUt93NEuKhXZgYOFZ8B5DCv134LjgQ
         RvduRpD4L6GWOX6OYIHgNIzN8lCooj7I27cMZ2ba+afh5oJ9CuVhRADjd8BaZwTXrblb
         B9w+5dEmXPYQbols1OdEWuj2HRpsaK2puk63nXyWcbb99P0ZUjdLPVFr1yYdh+3JDLSU
         YQEPn3YdWYnzoq6ZgE/B6NC74p0hEZeurUhg7q4Rv5zlQ0icIUDLx+IenGuIdK4kKIeH
         2I0IfCFtvL3LZ1Tk81pMnEI84zMu9oJjFjR40P3lcdnrJAaOb8as6RzgUTqW3msyfFtv
         xYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458860; x=1797063660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=xoQzteJdb8GJkqUms7B2r7DAnyUhgdtPHsKkVEgFqut37r0xX2b2lO8f35NZ5R2LPk
         k6BetRHIMPdCXwoDUGx1tcGAPP/mIBdhMR3FHGHHGy+kbZKN3UgASJZRXYmAlA32eBWc
         +KT3KRwRnpii8gfFWJ2vaHHu1KtzmpH3u/twIKhf8wDjVra8opQ67STI5xUN/byhf7Nu
         f9HwypZn5UMt89AC3G23Ntp+Ok5GZnOLP/3ZwPyLf2t2nSI/Su/QDF7ghwJhnCYgz/Rt
         +Txuoj9XKzonLuDYIoAlTVK37yZaUUV0I6UqKDZx7zt7lSVcmqCtAVI0jPjXq5oFgEIQ
         dV/g==
X-Forwarded-Encrypted: i=1; AL+hErG1YIpXiXaX70A99fwl48CwNxEutvfW+8fgxp22U7Ji1dqlloa3UaQrxw+eW0avELRWSLg5KWN2AYmdHzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x8JeDVtktlsUSeDcJSZ1vptDABAqHPTef2yVePt+z5zi5hARU
	3IvGm3IBtB/mSLV4rkIie/a8zA9fBH0PbjOD0Iuxd9uDiX4anR4FCurA
X-Gm-Gg: AZFdTZea/VV4+zqUG2OOugaUwytiKqZtSvHURhYqdInRTi9lpBej/yRisghE0rVmL+X
	8CfqBiQ7+ojhmG373j7TEEUj80+mrKyoUYxyAOAIPzncwy469cV9/lsPAOvwgsgwHG1dmgGi6JT
	R8ASyzWFVkbrEWacCeNWzr9zjND8qWKyStD4ASsGa9hQAWTbStqLwgkxeyxdTfimA4PPecRL4rx
	W/nWRK12/7bHZP8lB/kuhMjLjUjJ6v+UTpXqbEcRHoWEf+nKrLimuc88oWYNacYwH7gbgBO+Zyn
	oZ/rcxtHhcYvfzRVTTBK+9WNvCiwVuc8ARH7aTEql1WLb7hlAiio3coXrDjdD7hLQMkPIesoeFP
	GKW5iMbZyhd28Olyu7j+d27t9hW2tTW5ofTfCLa1/bXZi8hZ5codmDMUeMpaX87pdDj/Cv5t75S
	o3O5gH8nafRjLxIzbhq9m6JMKCdGoYbXjZ9CmQDR4CQubADGeZpBOk2JYV2EfpT0bzblcV4utta
	NfxCwUgCKHjy7WaKztStM5Vxr1x/gNuh+0GPaqHlNnsUffm+2WNS0ql0+KwjYmcdKy26LfpH9b9
	4R1rpeQjGBe20QqOk1E865q9i61UCXnmFROT4cYWPWWoFbnJiBx7XbR3CMLN4NjLtTM=
X-Received: by 2002:a05:7022:2398:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b5d72397afmr6421737c88.40.1796458859921;
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm14487603c88.9.2026.12.05.00.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Richard Genoud <richard.genoud@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 3/4] tty: atmel_serial: take the port lock in console write
Date: Sat,  5 Dec 2026 00:20:57 -0800
Message-Id: <20261205082057.2597000-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251173@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-4-praneethb2002@gmail.com> <sashiko-outbox-251173@kernel.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 06:59:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Does taking port->lock here self-deadlock whenever atmel_serial logs while
> holding port->lock?
[...]
> [Severity: High]
> Can this self-deadlock against atmel_tasklet_rx_func() and
> atmel_tasklet_tx_func() when a hardirq calls printk()?
[...]
> [Severity: High]
> Does this introduce an ABBA deadlock between port->lock and
> console_owner on SMP?

These are right, so please drop this patch.

uart_set_iso7816_config() holds the port lock across
atmel_config_iso7816(), which can call dev_err(). The RX and TX tasklets
take the port lock with plain uart_port_lock(), so a hard interrupt that
prints can spin on it. The SysRq path prints under the port lock too.
With this patch the console write takes the same lock in all three
cases.

The race the patch was meant to close is still there. Fixing it needs
more than taking the lock in the console write: no printing under the
port lock, irq-safe locking in the tasklets, and SysRq handled after the
unlock. Moving the driver to the nbcon console callbacks, as amba-pl011
does, may be the cleaner way. v2 of this series will not include the
patch.
