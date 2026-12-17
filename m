Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530279;
	b=4d3evw5y2u3hWMjfQC314kbG4gi8K31REo9xJLcyR74CKcfgkK0jSch6wNzhiephYfMR
	 Vw7T8ErAPw2nK0zJ58cmeys1SPyV6CWVwAIqVsa/c3waBUA006fjAjPxVfbapH7MUTxxI
	 mQ7rmTx55vAmOe5OIDp2KizooKwHQTbZNfNflXriaoTxZVq4Rl6IFScFTw2y/rG/4VJ+O
	 CUISIoKr/Aizgwq5DYzLSDVVevrvm9YYb9Ri3Wgu+iTjKZ7BX3UM94yhMxg+Rx/Q+L4NS
	 blDdIvdIxxOAqdAU0G3bveMiK0IgXcBVezPUWtJpOH0bsI79BXTRB8aUrxDzmx2110g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
	b=FdnoVjh2gep9zX6XLJXWjkAzNUhzW0/YzH12+YEwYaa6gGsNOBTPskfUb2VHIFjFWL2U
	 Z551Fz7SB2wy8R7CVTJriiYG4LHL7y6o/1I5bNTFE/SPlFop9TVqZXkvuL+xj0IvBeA2Y
	 mLq4t3pUaAfSwIcBMdjHmMjNQjLxjvpYqvN8G6Smh2bu777dEcowkb1cEJD7gjJmSZhIf
	 bqcgYGIX9/cCuOXPvWBZTf6vvfeLaxRwc5YdQ57D0wltk1gAtxl156oSWrJ1dFDRm/DpJ
	 Z3t/FiQ6IfJUc1f2v7n+L7Pue9hZJEr2x0m8hlUhsEgtiEEjoPGIY90aHLI5k9+culg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SI5Rc/WI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71B6606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SI5Rc/WI
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso706005e0c.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=iDIUK9g11RYkm122kpEvpTfFd6tGY0ko8HuVAuNsvOtTG9jReQ8/WQU8EBWH4ki9rS
         fjFWOSPQBogse9MYnvq/+YFjZA0yAMaWuX3I99f1rz11fER/gcYl1DGsMlPeqgPFCgmu
         A5V2Z35hDhGHao/uZnZWKM/VrOPnJGAUKlwzsz2+9SLhJ3cuvkxS6g6yT7VVEqDAnjBU
         I73MMYAKz/2DxVF52FaIsFxb0XkVQ/kQ5VmL7QouU1Q6+ErO0VdMqTgtCZd6QbH9OVO7
         U38PtMEKhJW/Ff/d+ycPPlVCS4PPSXc6OExACTQuHxYSABroUFAv2jVmsCec7DtCw1DD
         Kepg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=6Qk4TvH6o0Q+dYvvhLv4VDcNxVMWPD1agqXq0qTu24w=;
        b=G+3P0ekofIfQSwdKiNOwKhLZZDw/KfKcNxNjPCAFas5Q0h8k8CWhdi2TLu7gM1gGb1
         6OzTcufNfBxhFyCRgu9WJF49kFDlA5D8LqMNugjjzGSXA5nddSbdIp6GU8ykZh72gRT6
         4nPfQXo3iMbiOApq0y7jx9zD0ku2VSwRoAqkmBZ+3E6q9AS5bvi4fyXg9AINJqwaj7kn
         xwZcnEX92UEfdsnOhlUXIh6kguEuX9dfxnE4bwQdY8Nchf/Rzs+ZWHpx/DNRSeWLInw1
         Cx4MooPFeLRh3C14GahFAtGxZlbhCVLnlFNm2qqMRsZrFRg4bsDLrwIY7oAP4YBKE8Ha
         4LJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=SI5Rc/WI+bc7SHTudCaGXmdIT/xfllxK+89AEPs+NkZpvnst7jCuv4BnIivRhJXHdV
         Qku84cKkOYIIOOPQ+TdwyqO3YhYF2+fziNXgiOVaLuSSCep8ExGvhXtmwRrUxsUMGOIG
         ItPXwrJZqimCv4QTA9/sfvmeWI2rfnFG5KTVSbHJiTp1u7iBHiWUNx/mAI/7TP4d9HGx
         CTK1fKiyH36lBrojcnCpCVJoFnP1l0IjIp12JaIeLi+wBFrVhLW5c8u9xYnJphkX8XbS
         Tr/46I4CQDHcSdzzzKj+OwhcJldv70GNdU4pZxt5aXL4PXVSPEjmJwkh2nk1T+Fk0YLl
         Vm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=vVLf5Irm7FIDHSOiUVDmHjMJpVBnBndl3vGmM+l32/oNdlE8oz3FtNPo9LDaStkaXe
         J1Id82kCVV+OvljauUmL0v0gwFyz3O836FlMMDYWE5+CsabJrC2U/x1ety4RmS/h4oIF
         0MigCteC9Y+GbVqkIm97KFj/tOdfkCmatrYUlMdJ065gTuCFuJYFxn1ZQEVahEVfReT5
         n1VBJEV6/kgGBGAGnCO11DRarPyjtlmSBFUsiwaJfAVsunBgc3eohNQTgBRaKHshFw88
         +QbeDoaPK6sywr9nmhrkDDbj6x0OaNSoSnokOSJHUv554NTTa3wnlZA9M+RQbFdu7OwG
         ja6w==
X-Forwarded-Encrypted: i=1; AL+hErH32h5ahZvWRwU7kRgwfe9ew2xjvutlt7sseQ2S1ESx8NF6m+E57MWDG0BQmA6raOT8/tBRd/GY+jMdjX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkHmkvZEj/ZG0x8CWJOrgCICZ14VJLidNhbDaPDM/LKIiPOrQ9
	Eb2TWjAiEVzZPOEBFOftSs4LfYiYJKkRAHhW742SN09QnOEsKaMQB4wZv89Lk13eRLZx2m9yF8/
	7RFWVmKhTw+2pD+6tWGMUSIHQRb9jkpw=
X-Gm-Gg: AZFdTZcXAi1UOAoJ5SkZtBBgLicK3oCCtxY8Aa0REvP1futnEi4I+Ch9g/yku1/mysq
	gVZAzwc60HZspblKIPT5QsemIrKDdUwmMqLmxuwrD39FynzpqBdGCyMPiV1QFBHwrLn7cHXPohf
	QAtzC0vr9aBDBpesC1vti994M8zdqmzcUQVxYSPwb9osW9i8nthv/m3lEwSt1GeTqg4gwYeUz6D
	Bkq/MZwt0Yy/PmpngZBrpDGF3zt/lTT9RLvm1HqyiGHEXT5W/xzaTaro4AHIeGSvT67q7gQavZv
	uiiEYbATQJmL/JJL/mtYC79GSIBhBfLG6iRaEr4OMNXDWOkP6X/D0Ify3aK61wyOLr0VJ9Lp5H7
	5C7Z89Tk3cyNmV0dBrhWc98IYihbgwGanxq0bCfjrpigz8d6rWR9B8D4AphpAEf6zgmvwQ1DRMV
	o8ecqg7FijpOjUZKRdPMhs2EnhtD5oQJ4y3rkYWve8NZkZ9FhxrwL1LX6loj3wsHfE32umAHFbM
	/H0hevV7EIgsGhXi3TcgbDIq2Twuo31y8KZH+wrkxntCWLH/yHgZXnGsIN9lqOwN3OfYFZRDg==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

I can add it to my series.
