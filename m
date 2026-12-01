Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158698;
	b=yXb2jV/+c/J3CpW5t/f8xddViaSivVE2PQ3ISyVrsK/7IGh5pSxmLVFRJbKUc+YVf/Ph
	 2UenY7sICDwdBEuEjvFcMvegR4pNraXMjFB/eHJk4IHOzsDipe87nvhJEaMb/bkEMuyFL
	 ZXkEt1CvDlRM7RVHgAB6xWGGhXxNbulprG+FbAakIA1kKjJr7k2TyqFE/HpI6ymjClIZR
	 b6eQzScIrfjCNJoVFYFhSKQv4LciqqjiJ94PRX74UPnW3EjjV5CqhsHSLIMUuCs1o+ZKY
	 6Duwy/nq68yyxcWEtjT1iEHF9kF9oKtZM0dMBI6XkLvpnFo5D/AImVfveXOI3qblrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158698;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	b=bCMGbs/w5C8/oCzdAv5wRbceZS+5YHus8/SZi6LrQTEOCbW0sQ7xiEcBv87Eu8fzDopW
	 +rVefr2gbXHt6k2VT0G3dEYVrN/xJecwU+x/JUTNDocr9FCW6BV6abw5HrT0OQ1OibKg3
	 J/7XKdI0B/3iZE581zwwT80o0V8xIikERZ5jETaXbgb1annfPiAdUNhDKg72gkE4jr1iH
	 xPJbev2qF+5AyuvT7ltW+ZY0Rntxt9T0le+5aiAfq/KTPmLpfQ7leJ1XWwbNsRXVV5oH2
	 SWlMHI83ujCG0FQnMn4WnOAd0g4zWKLaZ34IvsxQqO4tYS+e/jSitEYvRivU26bUbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQRUeo8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E8B606A333
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQRUeo8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99901F0089F
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158697;
	bh=t48RFkhFeFuTs8/JYeLIeOsnYFQA+DO+KlMuWiHCTCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UQRUeo8NNaP44LEqF4m7/La/p6BVCuHCutzSUgA1IAeGFUdlCL9zDRA2sQP8E57Cs
	 KsAL4Z0WX8aG6TJoWmY9lFBAR4OmCH4Op+pm8RoN/T6dL8eWfLnzM5Ug9NXE2UM2LU
	 FAdi6cku8e7eVrXcB4Xjf39bdbRY3syoW+eYsVyaOcW11Vric8uuEvyf1T/wAqQOq9
	 jWomeqEvyq8zpxu0BeqUxPczOc0T0wgf29sFAwG2aiq28EDz4ORbcuOKkC1w2o7TqX
	 Rke+1jrHEmgEUbLjdAIPUbBDmddg8vWrfkCeVSazg3DsSkuOQanSLhchgjsHKi5t/8
	 ir4TAVTAKxEGA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1827529e87.3
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 12:58:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/NSJYXfULDOadXaZ43P0QKmkhSrcCwsw7euYb5694j62woJnwByhQCMxm+O2t4lmElAFiv4iqopBrjaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WFzLFEga/RvwkNMvmYbMFlCre2YzeeCR5cA2u42j/Lty5K4Mg
	w6Dt+s0N6+c7PVDoK3lNx6qAIpLGJmVPR+Nk0/srAWMAS5GzPRsEQ973fLmitmY1/AQe0pG3xrX
	WqlL/OZap1c9ujoRpjYkLxfn+SJS38rg=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11845562e87.4.1796158696796; Tue, 01 Dec 2026
 12:58:16 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
 <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com> <aad705560d3d562f7ad7703092433a88@gmail.com>
In-Reply-To: <aad705560d3d562f7ad7703092433a88@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:58:04 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
X-Gm-Features: Aa3M54o5wlOoOQvsCuZKTKgleEE4lsnnPQeAQS-bTbudjXkp--wbEXjPpYw9MLQ
Message-ID: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, 
	Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
> it. It already triggers on gpio_chip usage anywhere in the tree, whereas
> a separate pinctrl guide would not load when a driver avoids pinctrl
> altogether.

I don't know, it could be a mux between i2c and spi on the same
pins and a GPIO driver wouldn't trigger it.

They could appear in MFD but I think Lee would immediately
see it so that would be safe.

> That said, this rule is not really documented in the kernel tree either,
> so neither humans nor LLMs have much to go on. If the diff below matches
> what you have in mind, I am happy to send it as a proper patch.

This certainly makes the kernel a better place!
Send it to Bartosz.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
