Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244014;
	b=JLpPV+L6n0ocD1NUgRi75F2J62cvaf7q6Llft4IwWxRGxZZ49k3lMR04Z/7i1R+CWAjv
	 vASGJPSh5o5MfqxejNxxbefW3mjdGOyt0NSM8Of/dpFLqAJkikOJ2KZyrdreOUzR7U3/o
	 D8UwDTbFfswSYkguU3peXl2zSzlKMHGflYC9FmOaomkCV0SQzW7m0OiO1s/rw1IVp9sFc
	 LJ7wvE/5UFUt+jCkFHkF23lZpXhE9xVTsBu/ff0Ghria3wEh1A3cb3ebHvPNk0gXQKtCZ
	 X1hy4mCuv3YMKpC81WpyC0a9hXiJxfn+VLvEMmmUOvNY2Ku3wRjdxJSfsHR1B47ETnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iroxMtL+2OywqcSIYREuKc9mxiDbjuhHSdER+42wLa8=;
	b=zYgb7Z3Jc6r/FKy5qd/V6T4c0sqcxFxIrfyG2WJOX2UphVFNs4kDLTemSRQnhPlGa3Pb
	 F5AaU2zMRmz1120mAAmlq1QtnJtyYAtjSi/fHQuZzXZLGm4em8PSbE+Cb2xxHrpQYe8rK
	 TEEqgpL9Q0MUHXMlQAgt6vy0KaJZYuR0t118NnWdw4W6DBeivps3Vk8YBLDadHRyeyA4N
	 Y/x0t5YFTY133pyENg05L08C0kbKwdGTrG6r0tKa9vRUoXEWw7Ka5kyBjjfpv+UpbmUOh
	 IFeiseyNiSoWMgzNj9G0+gL2u74VjLCaE5rQ6XDio8WPcUfKIc54OxQ2+pHthxejAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwSKWIKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B626606A327
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 10:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwSKWIKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A847A1F01566;
	Mon, 14 Dec 2026 10:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244013;
	bh=iroxMtL+2OywqcSIYREuKc9mxiDbjuhHSdER+42wLa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HwSKWIKzhO0d38mZWdrmdX4ahu15zzWub5S10XJMey1GxqyDMANJkcwyiHF8DxFOp
	 Xw0EyXmcZHplVSh9fqARIHwgYF4ytWJFidX/JjiKQSIdp65BXj5bMGATvUdC0AZ8H8
	 48ium2Y3fsKTDzLO3dWgJumJJiZsk6dWydg6ooEXdyRSLbCmfUjobNRDu0CCtBBWKG
	 +MmXybzRS2Q3ThKgvH53sMGTvQXBse2XxU7xqd+paN2udGd7IL6936onN/uU2ewZ74
	 XOXt3Q1FqftXm7ZaetdRkrNwEb14M+01b5W2BK2FtTz72DJEFOGchFQXe8yNjEbuPo
	 KXXKQXVqcQlxw==
Message-ID: <sashiko-outbox-268303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: amba-pl011: avoid 32-bit overflow in
 pl011_set_termios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <tencent_2088095E0E0DA6C5F9F4CF1D5C37A5E24A05@qq.com>
References: <tencent_2088095E0E0DA6C5F9F4CF1D5C37A5E24A05@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:26:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: amba-pl011: include linux/math.h directly instead of
  linux/math64.h
--

commit a4e869168c4632fa3bf388498cad15e33a62c711
Author: Jingyi Sun <1045704958@qq.com>

serial: amba-pl011: avoid 32-bit overflow in pl011_set_termios()

This commit switches the RS485 TX drain interval calculation in
pl011_set_termios() to DIV_ROUND_UP_ULL() with a 64-bit multiplication to
avoid 32-bit overflow.

> diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl=
011.c
> index 7b1f99395f6c7..37bce32f0de48 100644
> --- a/drivers/tty/serial/amba-pl011.c
> +++ b/drivers/tty/serial/amba-pl011.c
> @@ -40,6 +40,7 @@
>  #include <linux/pinctrl/consumer.h>
>  #include <linux/sizes.h>
>  #include <linux/io.h>
> +#include <linux/math64.h>
>  #include <linux/acpi.h>

[Severity: Low]
Should this include linux/math.h instead of linux/math64.h?

DIV_ROUND_UP_ULL() is defined in linux/math.h, and amba-pl011.c does not
use any symbols from linux/math64.h.  Including linux/math.h directly
avoids relying on transitive inclusion through linux/math64.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_2088095E0E0=
DA6C5F9F4CF1D5C37A5E24A05@qq.com?part=3D1
