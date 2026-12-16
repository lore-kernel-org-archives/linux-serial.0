Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452143;
	b=BPCh353/z5/wCJmNLop10RWVQKZaoG668kXbf9CudamsoxkmjPXWXHzRcBPyQtMMHd3C
	 2DEgcN6cgGvXj5+AVH1ar8cUawIFOtBJw8ojyqHOcGgjbTQjQGY+WvJv44hOqm0rULQUl
	 tahGfXpRrpyN7fDZ5PPca0vJNz5gm1nmfzti57sNjTcI8Q62jr3WSlhCw5Ub7//NFgLhS
	 iBUVyHcEm8RPQlzcF6ZlR/ZHO3YTfcDWp8dTMzFtjAgU32suHlbUVZtpOKuyCUYjRrgw4
	 L9qockMe96UzFRrzLNZ6bZjpUExldfPjB+RHI7telaxVbIQJt06KjhKC2gkcJOG34rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
	b=ywOta2oDwQ9jMwmVQnmAPaWcTLTGcIhZ4rS68m3YtQIbM1Kkd8ljIQ2IME/XToNNVuOp
	 YmJ5dazfoGBAulwkNSC+mm1SeD10a1SxqvxkMVnwlyEkGxYe+XlMFekb19mpJryikSXN5
	 CUrMbRW3oQ0MRNyzriP5tQe9JWsQlCR2eyGQSpenL0tYC/vsonlCRRJ/ke8gAFOAdy1D6
	 /+4gr8sBtIm1yCAdRHQYE40MQmjlOon8XPmruYlulB0Ll38TVQ1nhbRFqvZgk8l5hbTua
	 8p4GfHnyX8t1Qtny8bGlaf3566QbQ8ZAN8ljE5IbmfUYzfAT/w5C2wuDySE/fGr8pMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523D6606A691
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 20:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523D6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso465825e9.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 12:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452142; x=1798056942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=Afesn65YOrcWAAVah3mddsu3ZikfHYfBcx2ESH/BfGxznKT4FSjoXm2vhTfIu+AV/L
         qU4pTlmwdbGwELE5tWYAyyxUBYPSZHwYmPYGmkqjE6uJY/kfkkEx5lPDxzZuHyBDTzYS
         FA/eSNWkk4p//sgi4r0pqpMEJ7IdX5PakdxWQjkYOm0cSCP3/NXSRfL1AWW6Notsjy94
         RZbzSDfFtOAMdD/r/wHVu2JWoYa/JnVglwAAwxR33FTmENqqOdsNdVJay/GPivC1e6fp
         btt8ZfRHGh+lLy6SIkMhh+amb8KtR3KWiF3f1BfNPhkNIsDYlVUsi/kD0maeclkEZohf
         s0rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452142; x=1798056942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=TreNdIa0zNhUL1BpSBpRvLihiDNrZbno4nbB3KHShhESkA9q0aFbr1yfosgpAF/1lu
         DxYmOUtJgrTYterxgmk9FrIbsoRIF8mh1OoEhrtcu0WEbz4lP0iECdwVulBxUtM6n5Yu
         QIONnh5MCp3wF+cgBEFnwnFgUGtwbolsmjc3ckj/I2uKtWxjDsZm6p7+s+1ICtgMG7nd
         zbU/W0VPqUtmqcbQhxYxCo9T5r0fRxsI8yeMSq9Oo1c+F9tCYIqlCNSOdQc8NrX1ghpU
         6Yi1MCtt698kYLwPSwFXHatAjlXxVVAQj95rW+8lRqf2e7NKoHaHY7RhyCiyK1b23C2z
         /qLg==
X-Forwarded-Encrypted: i=1; AL+hErHJTZPvd6DuWAnsdfupfcKnmaRHbX6yMl74O+B1pNzwOz8MDkZwejAbnf+MoGaMLTRJqgEcGNgSPRJ5PS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFBlTbSWbWA0Se5l8qvp+/U9XjV3Z+FWlqeH+OIx2bOgF+71zk
	Tpskkbr0OdMfAxjW5w6aUlHWefKr9A53mpiUSEaE+Gpi2meXjdfFfRSv
X-Gm-Gg: AZFdTZeDJP45Ji39/tz7k/vLnKTrnv5gjGZUh0xjonnbrpTDtivri6GlpB+O7KlDdhV
	xaFjOGRpN8xHE8qJRsJCDceGNCL9Jixn6oac4qbkmC2HgxZOe2DNpxf5I6zCR5kJJw+nI34mLt1
	88MeSZqPxDJJwA1XbW/wE0ehq/hJwrivWPbBdOHRSOWnnCCeJGpZ+SbfZJkhZvWpb9C2gbYTLv5
	C7DrvwLGLwawadOhQCDPsyO7lUuOPrNf4IgGEAbkJ304MSh0oD6smxiMkmCbDavh2zEBhh8vIld
	TF3/1iKJ+pih8xUSWxePjelYWLswBdiW1mCdIrBWy7nbuboNitnbgot19Dd3n80XR5zKGDGGv/w
	r/KJhCpm4s7hJmqkGbb6FSI5fVLvkp5WlM8+RjpyiVUKJKZbJMj4pf1OTASff+Hi6aIr/OB0b0d
	ofwcNErscFLFH8hyyftBKbqkv1P2pSfk87li7Tp9RplZsWvLQhIN9THSezkzB/fvwMaC6amM4hi
	SmXYfySdYaNhkRzmmuIikmEuBoyTCcbE7KGh8cQwhdeJy0+iv1lLs0lGCR5+k5fT038vUm6ZRws
	WVlA5hjRSDjkQyVnw+1JkOW/ibSj7L/EH4Xyw66c2XH2iDdNHeUSrlQXV1b5Kg3mQTSEMjej
X-Received: by 2002:a05:6000:4550:b0:48e:f47:273c with SMTP id ffacd0b85a97d-4ea597dd98bmr5447154f8f.8.1797452141508;
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm8593968f8f.4.2026.12.16.12.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 21:15:39 +0100
Message-ID: <20261216201539.3614309-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK_bDnXynK8dUNv@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local> <20261216162316.3209205-1-angelo.compagnucci@gmail.com> <ayK_bDnXynK8dUNv@ashevche-desk.local>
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

On Wed, Dec 16, 2026 at 06:42:20PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 05:23:16PM +0100, Angelo Compagnucci wrote:
> > Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
> > uart_8250_port, with their own prefix, that autoconfig() never touches?
> > Would that be the right approach?
>
> New or old but used for driver characteristics. I don't remember by heart
> what's there, the struct is quite a big.

I sent a v2 that fixes the problem with a small change:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

Moving the driver bits to their own field is the better solution, but it
is a bigger change and needs more time. I will work on it.

> > One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
> > and autoconfig() can detect this type. Should NOTEMT stay in the table for
> > FSL64, with the em485 code testing both fields, or do you see a better
> > way for it?
>
> I don't know why they put it there, perhaps to workaround the same issue
> you are trying to fix? Better to Cc authors of that code and stakeholders
> to see what they think about it.

It came from 296385fe127f ("serial: 8250: Add UART_CAP_NOTEMT on
PORT_16550A_FSL64"): the Freescale 16550A has no TEMT interrupt in FIFO
mode. I will Cc Eric and Uwe on that series.

Proposal for the follow-up series:

- a new u32 field in struct uart_8250_port for driver characteristics,
  copied in serial8250_register_8250_port() and never touched by
  autoconfig()
- move RPM, IRDA, MINI and NOTEMT there, one patch per bit
- FSL64 keeps UART_CAP_NOTEMT in uart_config[], as it is probed, and
  the em485 code tests both
- drop UART_CAP_DRIVER_MASK

Does this look right to you?
