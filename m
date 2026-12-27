Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395871;
	b=YhLIlo1RdydVyqXmf6zp+tHakj7tkjpFjL8c5ANOFCJYWtwDg8cvIh94WrXOnM9Wgt9G
	 odIxEhWG7lsQ4vZxibBEmQAwUzNgMlCxJDipghvBsCM9TaC7kPsBXKCNMguYrJyIDTovK
	 q/Z39UJhq4pqb23+/e3yijTlg3etzP4aMEOtPz41fW+SgpghNO2D07AAr8RvAWEjrVy8H
	 FDCrYlc86fcvxuXvacUM7tcnpLpjBYnRQf1SC9WBD5m+SNUDJaWDYiV+l5C1n/NSNeVBm
	 lbsRmYHxNYboUtoZHCh/u3Jn3rWT3ryqMvPgL3WgdklvjVyjWABrtdJxuibsanW9hmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
	b=zq7Mnn8Ly33dxX5Jrufkz68kfayNWftOQnVU4tGBXlEQEq4uzKL+2WLOmb/55GejfpAB
	 +KPOIr5tW9cKZeEjx1osiRmslfNooSSN4yBtIgrdtWRe3wpE+XKlRPZZI6vx/F/9aCgBL
	 /5CVbXjFZ82HmQRSAZuWzrtfOtpK2AjRjbeMPN9zo82D3AttvM6Tisn9tiNiYNI06BrmP
	 jp2YRjEToleYojxyJeLgwRD4Zyrcs/40lHpyRZuKwskRzmN5XHnv3YWtA18s4Io9Va94D
	 cT04uxQhSUmgeGD0+S88Eb3ynyHnUoC92y7t5iBw7r/e9r65ooT75AZV5ziaqC3hnsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199C7606A31F
	for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 18:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56081eabcefso37929101cf.0
        for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 10:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395870; cv=none;
        d=google.com; s=arc-20260327;
        b=GqQAsrzWpzUHDaww13kDn+MhSzcvCsK01kmggBQ+wXihgY3Go7BE9q0FhbHy2UEJHI
         F8hHuM5lzU3RTLR8gvAo+PuzWaq8UWNJ1lZUZsY3B2zA7makO36Ct761/8GgSsn9MqiF
         KnHzv/CRveMZngplGj+M5uEKzJ4xiVXkvNsY4Q18IrLSiWKx8PhXGHBDYQzJX79+GNd3
         +lsH7CyUGkKaCS0wshNjhO9lhFqBgoWtUPLUf4RMGaJdYoSagIJslQA68jXAJwk6GqDu
         ldzI8IqYDyqikoOj27/SDbwte1UMTIjh7NI9VAE+Vxh7XwyCPQaVA/kVj6P7xrL/1H7z
         ubJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        fh=t+7sU+2WHG15ASMGND4jay3tV0j09khioArN1Id+Kbg=;
        b=YZ/EbImrGDAt7YACjcHxesK3tYZpw1L2TsGa/sDhJT05UyKdiJBqKYitUE8tYO2v+I
         2qW5lP4c+z3EwXIdsFtNv1Kf8dtMRS5SNEn/qjwAQgeFK5BpkfBilRkSrgtnGZFiVz6I
         31Rshlv7qnAs6/8Xr64Kbivnt4MJ3UAT+eTBj6eBouq4z3NVcn2Fc+4IfTu472/K9JPe
         Z75oqF3MV7c+qfznoBQn57Vl0TKYlgWOV3GsvJ0K4396vN33NELoHt1BAjaYd2u5Himh
         AifZfKOq0USjNLtU1jdBnwxroz+xcyC3q1zskp7BoKfMj9aGmrU3iww/J1JjyniT9rgx
         sYWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395870; x=1799000670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=psQSHbse3cmIy/pNCwcU292Vr0ZlveBAdbvdt9SG6qJWXHjlDBQC/SJEy9OYfoAm6n
         0WMwBsxK0t0NWnT8CCG9OG3Dg6mIit+updm5SwZVOztJGKUbikFOkEzh1k2zOoVtnPG3
         TRIDGBnsGh2XCTO/3M8rnSfXDfOwU0SE+g2fEKu7mwfY2rHa9EwXLudx/iccckDD4kLs
         idupK4KANG3hLMPclIFa3dynSbmlnbgm3PEFqYzv9CCkE9Fm4X95CmNtIXuxzij2U2O4
         DBmp17WHRX0X4emb4NSiYk+WC/4PcU9E7F24F/v03yD/h+Oi4hzMR06Dj4GzgTM1wb8N
         PHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395870; x=1799000670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=UoVVnRpXm14yxNtSCMWMoEp1VPI6DVPutupZN/+G0H23DNojBMktrnIfOzl577IAq1
         2xeWgHZZtiBfUiR7rRV3+2CZ8dLLR1O/Ai40WWr+BZ9HnWlfTE68Yl0jaNMIBPgvNUmE
         TC27s6vZh3FJI0siYR4BJZFCK45WoLbu3o9NTVH8uwjmm+MWGfVNfYYctpAt5R0V1eUq
         wVYiUmsST4Ums+iA6GLTu+nMsdebDDKXNHyyw/914M9PcGM/X9UsDdwVEbI5sxpkLhqJ
         x0GsbKYBjdUZRJpto+dTFrIVivwEezcD5vFRSPlDNQ/BxvftLSwOail+P8DVnq1yWSlI
         oqzA==
X-Forwarded-Encrypted: i=1; AL+hErESUGtUgEoNSYDG7rrkrOFPIH0BYjveoOtbv1kOBiDFQv7EnaSi+HJsbvCCeqW0wE1KU9SbyGt98lrNvD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWX7SFQQjemLeQu+xN+Gws+FFeFAdP7k6J6BIZMK/4NnG/tsec
	LO3i/WJGrnP4qafezhTisY8bVQEFzUvdJ8Da6Q/ljqSvBCU3WjFE229ng8b6buBeUUsmADJdRkm
	H+dRvuRJXxvJjPcSTPS6dJolzj6c+lHvSy+3315k=
X-Gm-Gg: AZFdTZdhWvF0HOjhpNdvQVRE9KtWgqnOurY6/wR4lXUymahDragRXeBzmRSi+JQOENG
	FHCGP4gSrrRk5Nhpqa8eB+stZOGzwb4EV4tT+XAjO2zWGu3btTC/X6kRyt1tV0tzcpki/DzMSpd
	dlj0FNwLUxdo9rZd8TAIypJQ6AX46OKKNmXO6OOnfAutgYoUsBq0JyzQ15s5jLTgvtZ4+GCn9Uf
	17AQsLDHjAD2o3WA2RDbM6JMvg1njq0RrNhpnBbSI537BtLba+IEZYsKId/JWYFOiJ69M1unu7R
	bDCTMuII6blHyQIp7MVkZ4Smhj6g7Pvvzjs4x7Tp/2OUnrYMV0gpUUq6aIDfkA4Gh6ipp4xkdv3
	eYF/4GEFzAtgrSPcFt+Hgh+oYBAXmnw0ET+0MQk9BcI9Zi3f+9N/+J2NnUlgegbL4Al5kN2wzem
	F/AOZny8xCzU/vvCsgv8fljaBxOLT8+AZJofurIZfX
X-Received: by 2002:ac8:5d52:0:b0:560:3d0a:6c9d with SMTP id
 d75a77b69052e-5609bf06e4amr248199931cf.62.1798395870038; Sun, 27 Dec 2026
 10:24:30 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <20261227171409.GA133626@l14.localdomain>
In-Reply-To: <20261227171409.GA133626@l14.localdomain>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 18:24:18 +0000
X-Gm-Features: Aa3M54oy0bUyg73pwTvdi9HKE6sbztDzOjl-2-KvsC41z7CeTxwJkizk5ziZA0M
Message-ID: <CACxOQYQvYMpZxsM20iLmtY-wEcgj_g5LT8TMt1=8Xc2LYsyy3w@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: Henrik Grimler <henrik@grimler.se>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org, 
	peter.griffin@linaro.org, alim.akhtar@samsung.com, 
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Henrik,

Thanks for the review.

> Does the vendor kernel for S22 change the max baud rate in the same
> way as done in this patch?

Same place, but a higher value. The 5.10 vendor driver (exynos_tty.c)
passes MAX_BAUD to uart_get_baud_rate(), and MAX_BAUD is 4800000:

https://github.com/LineageOS/android_kernel_samsung_s5e9925/blob/lineage-24.0/drivers/tty/serial/exynos_tty.c#L87

I used 4000000 because that is the rate this Bluetooth chip uses, and
the highest one I tested.

> The above paragraph belongs below the ---.

I will move it in v2.

> Please test on 7.4 as well, you might very well discover some other
> regression when doing so.

I will. My tree for this phone is on 6.17 so far, so I have to bring
what Bluetooth needs to 7.4 first. Until now I only ran the
set_termios code of 7.4 with the change on my 6.17 kernel. Bluetooth
starts with it, and it does not start with the unpatched 6.17 driver.
I will send v2 after a test on a real 7.4 kernel.

v2 will also have a new first patch. The Sashiko review found that a
clock which is too slow for the rate can give a divisor of zero in
s3c24xx_serial_getclk(). Please do not apply v1.

This reply was prepared with the help of an AI assistant (Claude).

Best regards,
Mohammed
