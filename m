Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499508;
	b=xiP42cEgkMsq2jl+/ldF1SzdyJFCZH2arW5b7RgzrleDsd0avGycPR8kAZJp/LdB4dVX
	 +6ShdcyUDtXPutH4tnQI71R2M31lzgL8k7OqeHogvyFOZe/Y49eOavBMhZ1db4zCfcEvd
	 wwkG8zvwzM5AGOd3TcCR8q3vDjQ+F9kBAS/P3VR3Mxb7FE21nDvtW/LX87t411rTM1zrx
	 nBwlfSFX5anQDgWAqWPD1XuE1gw6H2fF5rmVSWi43S1C0ta8ttUaHv/GVE6VB20fvnsDq
	 zS2tklq4B3UdwyqLwvO83Z5EgPJxJ+YU/KvIzJHXHyT3xb5f5nteFP0bmTPk3FMce1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
	b=D87iXgt7xfbHhiv/DBBZPunuqZpgPfjmsPLB1CWDHz9hPSOQRMrgLuo+PW0f05etL+sV
	 otC3e1Wvuy0kuMwkhqAfGJdNgbbKMtexwmCRDqySmr3FN+ZAsld+qu6psuEevbQp2tBr1
	 qzKzULs9DEOLuInivSCHmna82lX7SCF9de3WlRVTACXspIFzB6CG0vGxcbFQpwmV9pii5
	 HeDBupD6666yJ2B2r3QhhwM9+bKiCK6hGwKWNXg2dG1PfyLncR94gOGqbT5JubjhO6NNb
	 glnvQUVG6F3hqtItkpbCt6kcEXK5t1pj5PRQjVLxtMoLFWCza+Zym8dN/iLWwLap6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE691606A6AC
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE691606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so4012525e9.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=BKkHYHjGGFGmdrj1r4sO1nVXBFtR/sJKY1RaN1i1mSdO75n7/38mHHPAVvmXayWo9t
         hjK49LfHiQO8AEsv2Tsy6f2RSsfMF+XBpvLtTc1gu3WStYgef9q6EJDJ4bbZEGIB5DDa
         EoXzfy+SI6Ndi8Pp45fVuU8tiZmNSeaPPOTkpQzpQOSWWHJ6S6jFUIq3UCiUORlxaCkb
         0UWIjKNzaCep3hnFuFN+dANuRHLnJaMoqgEi/cJNNA4/F/Ol1rBwm78F+zMtOGFmpWfs
         AFKgH+TZzUrh0yEDkyioHmdRz1eGoyTYqRLATtLgCOU4vXTKzgki0O9BHHBTCH4nDQFH
         FQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=JLbvLcBoFtLDE/+0KUTUN4FfjmOxEHMUfQRf85uvnVYw9INwUYagDoqk7u6yIZqVHS
         H8lzG93NaPwIyc3vIRkuWxE2Y+Rdami9JSNDLj8r/0ZEmPyVCLxrypUeP75nV3+VBECf
         PfV91lpn0mSNHuqDesJjWK8srve2tdNV1WaN2ed0PObC5Ld4akQK+mr9lbB7UFSB6e5W
         pi3GLwE8EvQDi0I+UwyedzZwrW9IJz4FRzE8REqi0uQlt9xFz+szndeR+2Ty0tttWqzZ
         QrQ6lkf018CXx1up/ZjqfGgYyxTEPt7qb2ZIJ8GULbgIB2r2RZZXH+FQXR6RJB/5p2gC
         r3/A==
X-Forwarded-Encrypted: i=1; AL+hErEB50x+go/MJLkSCybyJFqxdufJ7kkpHtVZDTYUPta7rMNKfEuMUis8soPXgKOyngEkIWFI4A9OxbiSL+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQfI0+b3ApE18W2INME7gEoJjFO36p2loeLzsPOjdQ/ZdxjpNa
	Iapsd2MODs3lRviq6GpzQ9KdumCNWsgJzttHQHGGl6a9V3bG2EXZYTZl
X-Gm-Gg: AZFdTZeH6NnbSzULuuZ+Y95c4dXQQpFP+Xgi2twV7PwUDLvko3sBButg3Sqp5xQErhx
	AKTd9zejIcXRShxpSeSUkKwrcMzu7bZI4sHYo0Vxw7hnaiXSsUoUyVXo01RMeGHvb0kiMydf8rX
	orAvXYbWqe5HWWiWE+3vkq4BiW52GxPEgyDdWkS+E7hVw1awfimGdLtGj3locfkVPSdZV0uRMWw
	MEWMD/aEqEIaZT/bFggiVvztIWRUScNRd7OkucksRGfLGigerf6iwysnFB0RE7xUs7YjnoisYku
	BhgqIp6xqK1EvF81FlJtM9Q9z3VwSIhkblBef710eQF+axgbApFWmebLBo9m5N8M17I3ADdf2UC
	ibrwAc0278jUt6GitwIX2HqNWcWF+wCAJDZ2hfrox2LlTJWi+W2Lbd5QSk9ijsPCNVnFLzv+xTC
	YL44dcG/bIsux8Fb0iBFZZa8Mpvkym857jLqfI4sIGA4sc/GyLVInOTgsr69T83OH52qNhE9fXF
	Qx+p9Vg1yaTn6lubXZ9VG6KPLrtO3JLocCeShC/0AfZ7e6XchGkZE/c+TE2n7XKPVI/OPLZ5wII
	Xxw8Ug0v9Ym9eLT3u8vqb1jCSLh1QuDuWcWqgjgRTFMmTTFBHaUwo593to8+xMdgVVyhNGOR
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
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
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?
