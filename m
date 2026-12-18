Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582753;
	b=eaVHcKZaUHxW4Oeefx6HuqHQ9miRCYwZ0pyMWCuFN7EghIvEW8fOGEmcytOJteMnklfq
	 HXF+9NcsMagUrlYPSlu4TBpgjYaQxhPjswb9enpaZbjGqHSxCs9Ndacq+M2x5Z06CgX3d
	 ePiWx6x0/zHIACR9aVCaNgKLmxJWiUhtyfDZpSFI5iaiaSr+5X4N6WBjMiP1En6Ba8z+M
	 6zkExco4G9rquCc9caLMitFWsMMaqFvYpwtWMop7LIxXUejxHTmVfqqaUnSQX5iDwkO0M
	 TK9lg3MXMfH1sA2e3wnQLvLweIUQFVUK8QYbQgeSzUaK4hud8V8H5DxOJfcO5ZDBF/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
	b=EbWezaaJYgPu/ZRaNvuVC231IJ32w2rbSQx8X6FpO92IcBc7hp3WFd0GSwprhNBi348o
	 6fBr0eADI9HkaNr1w77CrU6GKU0ZLxKQVeJrFLaie89cjENx3OaALEE4RosUx47zxAs5G
	 5QdJRfGdqo1Ny7H3qBF32OqLghn+oV9ZTrmFtX00hnvRXPhEgWvGgUpomRc3BAd8vDEeM
	 JZgNM1fLWt1SeymdKrLpqA6QwdnGSi2p/YQWBl4IRZ9ANyobyUyzRmUZT01gYfsWAbpW9
	 OGBdSaQtcE+nFautLMY6F3Fe3kjNvWsIvwwb4gzt1rhIRHuHpibG9OywnZhdOQuJtkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D52E606A32D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D52E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so9843275e9.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=CrlfA1hrmPfg1cmVrPEe7VERaANHRH2P1xrzPPOq8m2qy0T04B5GPaD8uw/9dpNfb2
         LIhDAgeHfuMCTBYxRy+HWBbGLjJpcvuHDdVYLbjGnZMRDt34VU7ogNO27Rs+dWDo1IB+
         TYQxPSUA2pyiJddjqWavOvDQMLl6GgwsKRfQPRZm9gyecBzVT1B3z7GVf5CNMdpjxoKR
         KMK6FqQrboIs8wWc73eCMZppFXvccNsCoz5uQ2log+1KK24xAPFCYldJngty5XX6woRZ
         1sLoN+EQNA19/huLH07ukcWEcsUJkmjJV5agNzUz1zLvjXrKYJOGWozcHh/cT9Sx2Hge
         xwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=YlthJqVvcb++VoLmKuzfulJVqik/Oy3kAC0YxnFaKdvI/4VwQQsy0ytiBQGqnqnrU3
         oR230VXNPE+5c+H+JH5rZflgCWjmISOnXmYQSqMelZkfBiNtbKqp+kZr7tqDADAp7dVQ
         LQicSaZA6TeKIM9rYa4wasThoXFS1V1YbnnsnvrNx0S/z6JHRnt98MHY8Uqe0I/NhnnH
         1a/3P9DV3UcAz16an5nEe+x4lyRxWckH+6rpsaUWMuKZ+Ocg9YqWeF2Lv6UAA7ebJW35
         aHgv+djYhWwdo0KZbbnZ55VyD/Ug/XdsBHyhkZ+KjVPlk/h52QX9Ot7Id8Nz1pvFqK0p
         qu9Q==
X-Forwarded-Encrypted: i=1; AL+hErFMSJ2wIqICGuf4tBwc+ZSvDcry/dZ694s8sN0bHl9AacqJ7IgRYTgNIP1WGu35juiYz/NwCuV8CqLM5Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnPT3Mqw0wHXS9KPPh6Rdrczn5PYPjqEWducu9qeaxRnDO0T+y
	3sUEtQZdiOBUvYKHlXPl42zwbA3EflApIGQCsMDtGGi9qpbzurauI+sT
X-Gm-Gg: AZFdTZdYEO48JtIzL2PSR00OjY7sLAzAJHyJpNG2goPL//dnEfN7qf1u08UGx3YVmpF
	+/rmmZx7YNROJUq1Pn6KgXQcpiLF2rPb0qFd3vdjBGv785p9nsa+D0jlPHtgAcVEG3LVvcuE/36
	RSl1BGWdEkguejrBziTd2/RCVKJi4RYtCLqiUuUWVIFw7nb2BMZubr6IJ/VcxkKjtCfIqfgtBfs
	zveOc91r5j9TsbOXamXUcyNFclc4KDqHQaMzHhbZRVsiWCkxj2Cnxuh0pBx8RanRrZrSvolArK2
	u1Olp0u/UWAeV2bSosDV1+Vk5zMIFy3XXROjlarIythJRbRr+4H/6AS3tvHlov1m2uX8dzNXVPx
	8DI+L0rsCT5gnPQgI77vyBbmcHgugNoWfs0QqfnYo9cxV1wUbeQHHND6dTjSFq+IbwEXxRHhCKG
	7SIMLyy4vN3A9tCxT2gGr7k5FCk9qMbhtEhOUeT87jyAauRBEzN3ncCF5pg+JMrv2l7EX9suqvB
	Xosuj0ESZj+F3RgIoNskBsIledAc9Xy5u0UWsMPz2VEpoSJEDKuc6lPxTw0UN9RnARynoOqWqe0
	SQ/cXqpVSUXcA/VRXlHBolCIJ6sfDJFjGUu2qg9RVZzeQ+XBSXYHXl7Q638Dn3fqsvvOFgGC
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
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
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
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

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.
