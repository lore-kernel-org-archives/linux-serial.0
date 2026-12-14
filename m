Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231041;
	b=SzD2SbxTgl0Y8wQyJ5kVc2QIvOihZECCBBmg3cFtzl1FCXa9gLm8TbTGPhUhtNDT3FCQ
	 J4a0kIIM+rebqUkHg2EpCgmdI0uilOF12SaKuITXUOZKOMDsac8wtLbg/kFDf4gdKzLWI
	 RZYiaks+miD1wrQVEBbvYj1aP9k6xXAF7Zaa9IdBZVuO9ErVFPYOoXRYXDBLq9cKmBIRy
	 qiH4mm04dtf6vglqtgs3Yc3csT/XBlY/DbkTsj2e/wyGeW6rSnj0T6q2nKew5xt9ey45Y
	 RmchHus5c+6VOFlxyTr5Usms8BI0T3+2g37hCZYjDKcaFgyTjkOppmM6E2qS7ghud7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
	b=CfzEPRT/eoQvk/ruCaa2GoxzMTKvIA3TGu2mqWpLzeBb/Gjigm3X4M92+FXCn3MefdC3
	 eG1CsaTIEGiozNQhc3dkarr9Db3M16a8YwbOea6Dy+BVtQGI7jDRhsMeWlUkcqOSOMnGo
	 /onAQElk2GWRlaHvU1KMAijvyfewSx2DzfH5n5Q+C0qKX6xwasJZwduPmsYTiTOm+J2EC
	 n4rP8jVBhVu/Iao9+UtX0J3i0YaS22gCQSG7qTMW1V1vlblLJMVA3FQxu5Ogwqd2vGkOb
	 JpONkyd1fKING7psf3iKpF7NTpm7IhRkDEkm49cc0NhuM5o8fWv9ljZl68iaUtjK8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2907E606A329
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 06:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2907E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdT5fswg
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so1091350a12.2
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 22:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231039; x=1797835839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=PdT5fswgi/keYh+N1huE5nyvL14fYxJ+uREmQTChrZjMlJVHxAI4TMOl/LkYxnMHJG
         c+wMk7s2Fwhlv2MwTfg23BlWd1Bb4S4MpI3B/p+QWh/NOEVspkOG5KnPNhJplWDZfDLU
         3r8/seWsP3ItFxoOVjsHOTt2EpLudlmgoG8s3P5jEhjKb65Lc3ml/pLbnPvQdszuWJbN
         vzrJSmGvuePsa4H4uq9jHlBBFiCGREpfttX/q0fGhzxoWcwOxmhCzz0UhUE2AUWzM8GP
         LOwTkIiUI5E0xw90UVK1d20/chJRGKdD/XUTsnL1B3xzvYEGOvCH+p8/2dwE5pvM8IKp
         LsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231039; x=1797835839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKG91hnPcVKjSlRRXiDCr89GZ7E5KZ/mXp27L6ilK+U=;
        b=qsZx3mhbALhxifFwkWtwriUJCdUlpp1yBbgka2hufkIgqnmikvrq4xs8I+atxyKMKi
         JHfQOSccAnZte6gqQalRg2aU4RUo0rZDMfX/lUDKDQC+nLace9doPAG6nRC0STuHmAB7
         N92TY9cgwg34KQ6IpzuykN9Tm38/NDThV8v5mVyekbwQLRBUt+YDAqdfWOW4gTkG6S2Y
         TvQ+7DaA5ULWrEybvWYdozHUBbqQHUuFykf9l3YVvGhiaJYL5q8Jljq8aVmkDibUnlpp
         3zlc5qyO++m4GlrStXAnwHZH34lcz7SIkWSp9WYSnuO8xxWnz3wLSBESRouvY1LiWsCP
         juEA==
X-Forwarded-Encrypted: i=1; AL+hErFvY0nzcC4N4dK8bjP7KZaiIIESpb+E1Yi6uXGOAMZL+tRw9PQJpYkGa6yDOTmJiBAOul63Du2zSOFJ+Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1lboZOPIipAbTev1UPeIxchd5txvIgW5C7uJciA2jgXNf4O6J
	sGd0mzDL4viK0j9PBk8W1N/Jm5ySMGx+h8XpPdNmLrFnJDlbBKXSsGqy
X-Gm-Gg: AZFdTZfR01PKytfjK9j/ZdGbC5hHy14D8F+CL6PPs2oecpS51EbQ7SSPdREpUAiSfAW
	YJiQQJ5KfdiOSTG49N9z10KoCPme7kuogHasiwqLLuUs8iChS39E2EdOmnivHWtJEv7OWCdyTaZ
	e3vPnNVky5BPtZzq7YgSxxFgY+nTAqCOU2nh3sYcmAk9rlctlIUPVxL5rTwyjMb3cLYXK8uaqE7
	rrEL5B+NbVU7jvrzatGKvJb4eBzLp97Ce+Xm/vsmiaiX5CgLYHEMJ8rLRIJYrLt6v+pMvBzlIsc
	cBTSHy+FnJBsBS9py50V65GpSCTCysDyLDYfg0m8+ZMOCtIimYE0AV2Xf4rqwKvNgMCufEARACp
	vW4UYYptm0kdbYb5edeNm/sFrREKfqTwTHpFJdetkBsKAe99F2vU82FsB8w9tkqpRNiFMzu6EFW
	8Mk+IgVwerI7LqvS8L//eYHlgKyRV5Q0zPPl5eD5HLoEz3EqRhewjvc3sluzsxYTIXNMH05TT0M
	3Vuu/0PnaiCpW03pPRJkPM111m5NYXRjtCtiKcra7YqhPcV+6CqBUNuCRAzGsxnTyZGtwSrKkGb
	IRO7q/mxVlIi2X0f2eYioly5FzmSZ29MH1g7wRJ/Co03AeRiDa9USQL/Nw==
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr4748437a91.24.1797231039425;
        Sun, 13 Dec 2026 22:50:39 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b90fdae64csm3193711a91.10.2026.12.13.22.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:50:38 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Yao Zi <me@ziyao.cc>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-riscv@lists.infradead.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Radu Rendec <radu@rendec.net>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Samuel Holland <samuel.holland@sifive.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Paul Walmsley <pjw@kernel.org>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Mon, 14 Dec 2026 14:50:27 +0800
Message-ID: <20261214065028.3392105-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
References: 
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

On Sun, 13 Dec 2026 21:10:02 -0500 Jassi Brar <jassisinghbrar@gmail.com> wrote:

Hi, Jassi

Following a discussion between Icenowy and me, it has been determined that
the mailbox driver for the TH1520 and the A210 can be shared[1]; therefore,
please drop this driver.

Thanks,
Han

[1]: https://lore.kernel.org/all/20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn/

> Applied to for-next branch, thanks.
> 
> [02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
>       commit: 093fbea62bbc
> [03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
>       commit: b4cfbb827ad9
> 
> Best regards,
> Jassi
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
