Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499505;
	b=aQe5hnmTAFz/ucq+io2ml/wrvMV7PEvnLeuul2MFTcs8H91/n53qz2suFyAg0eMX29uc
	 yxmd760NZRItPKZLUslvMiggx5iy6iiaHZ6VbHHRwD+l6RvO1AmFiQX07tQyXgKObTP2V
	 IYzuxsYfdoVU6kH7xP5tqJS9X3p89usq/8dawJvGR4owUt1TkUiqffi8OoiWln8XAvT5A
	 jxhlih4/pCW0O78PCOSWg3ToLqc6r/5YNg7CNb6STwmXlvgg9HA5CYaHeyicYqnPbgvot
	 IMQX5BWqttumNUv0hu0EFrzMq9yBhYlqwcq8tRTeOmUMqLTPy0n0i9H/J1hVSA38D8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
	b=C4xz9ghX+mvKC6c2m2bIN9IvlBIu4sruLXJIkWCF6DqPmo+7NIi5tUeHZCPPqbZl2Tr5
	 xHz3NR58YV0tmcyaCq4TZ8jAk6LOMspiA24Jdr9Z/YdInuR5c2zBq9xNtQ/4gAbW1Hzsb
	 0nR9nTTez2/wLVP6LDCYdhRbDCVFbHMxGb3vZuy/tJJ7kwyZiVLK8qXpRGvC5sXzk4ffx
	 qNunvuGPxPanNS9n63SDk02/CG7GjEBDFjppSv4IkBv5Glz715FaJTdfD386dcWK/GUnU
	 +YUMDzenlarYHML6dh/6YT5iCByTyjmoiH1grt3ra3HXd2Kp1vVpcVN5XIiK5IKd/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCBE606A333
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4598525e9.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=yZfuWwNgsbWABzRwOZGpLTd0glV3RMUP/U6oiaT+pWQb6bu/++60ao9jJxXeNnFF3v
         kpwvxfZvOQNVWNDgin9w80GWttsUFQwAOMVj4nqRrWNcbvQaFVyWhGHOkdhn/APO+Un0
         OuQXCX0KJj2s9iekTp2hJSXZVJ2rJAeRMYm/O1Ugh3qnKPKAmZGlM1lguqhDPkmy3tRc
         SeM+Y/qKb7Hs3uBrL6tYOZFfb/P8TqeR0NHKaolIugRXHwLVLh0cMvUYl12t7+6YHa96
         iZygJX09R+lxA69Ayz/lWLFIVtztjm+GrJe3XP/Ts4ff1BIZAoHChY54+YnDoK4//D5r
         Ue7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=wz0dmlHxsYjtRjHaoRVkRA0QKXEUhnDkQfkdCBcVudhWzvD1c907g+z3t1rI09jI5N
         wLgqO/7tVrpaAR15r7m3Zdy1g8UXmrGSwqWRu+fA5h3oIfRRAhO68275t3Yn6Mj02FCj
         nnnQL7sFLpwUp/LSSpQOHtNfBNSr1ov+f72NvpsU0zQCQMBDwKmSz9V5ywP7bdymrmkI
         PU2/TXq+RTrB2mwpPBws5DWaU/QuLuHV/m4GW655ObvcXpwT5uBQ2rRoqX62a/RAAHlT
         E/cCtJ9C3xvyKrtliEoyKb57jAA4aY7Dgf/sOoh5gLWSishyD11BKfyEBd2QdABMRWmB
         Ohnw==
X-Forwarded-Encrypted: i=1; AL+hErEUrfUYs5UEimlRpdTEYlqGfB6NMdJrj/eMXLg8SL8AIwNUnoNFlquxmLXMPAzPsI4wPb8jNfGKGixgirk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLkT5s+IghUz7TZ/a8ZTeYFOJVefGQSv2VO3Rw9q77fCujsQVP
	nYQQd2N5RkVnQAVkc2zuEuk7Y2yHAqBgYFZ0P8jN2NDVDUFqBw9cLId8
X-Gm-Gg: AZFdTZcd7ca3O5Sj7sPXdAr5aTjg7P35xjadt2Es2V8/U8rJZECnU6X3Dbcnzv3152F
	A8Q6XQqFAHj1y2hcGK+lek7cRRQylxPdhH3DbxpAlgJB/ydCbELEQaTPlergZtdj3/3ftbpfo8R
	dPQC9xe1d6W3fWS5eGY2j24ggs+60ZUKLGS3pSLuhtKIYcXXgsPgSGgo0LNdZTtYGbkGk+fmNjF
	z0fIOvvXqphAIZZrHoPvUNpNhVPyZYJmMcdfylggj6Y0lD1zyWoThKF+MHY8EnjW2pGP0Uqhp46
	92nnfYDo/fH86NB9TOWVFI4eCTHeC5K5UXXiYZq6Ldl5HKUgjhs6z61arvSwrLYjUuAcpZlpqnv
	YiAfcfgvxrb3axnEarjaagAQ315p4EmM8XzyNmpYp8w6PRXAF+NB1m8570vsmr4A3ovr0vxmezO
	+2feMj/XhaDMsGciNmMH/U+ZRmXJtbCMTQewFt5UtAgouO3FgI2vO5gCk18U75RtqywjRd6yDTk
	i35YHzTgA5yY8Wblt+aUNmzwL0GUlwlFYtfhEWSNbLNw85B47+bb1XlIQejpCXp1Ju2AGslPXdS
	+s++R3iTvaH8YQHdf4MgQ7CKwALpRiIqTUleH9Sup4MqHssAB2UNLWUnslaVjcSPCHEVSndyNnL
	yCZQ=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/
