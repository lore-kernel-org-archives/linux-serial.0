Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327394;
	b=XNp/ZlgQDvRtFXYVY5a75HGfYCK5DB7pjV+cHXKfi10QQ2Gk+dFqI+Ev5pFZlXCZ+sJq
	 n8xVkbPHVFXHIWfuEkSXhtM9vha//Y25hLugPlDkxTyLwP9N8RCKM1qRJBuD16gosBaYu
	 FWMOKFJ9m/xjUi4lK/n3Y2gWn8+DaSoq8zYYvANlCGc8aLfjmTZxdomUGSNSwUx2IOBoA
	 f1XXOsRO3t7bx37G+hLfr6NH6YwZv8WcLLt3/r77ATqM70JVVTObu78xMdOb9F59kT6la
	 6QhsgMvjlX38Jit1AzPsM4UCDCrNXHeiQZYdFmPbXWcYeGJLfFHTLkc+q6ZNyJEGA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QgBRxHWambHqymKrvDtm4Y7B1SeEscodIVhuijTH9Kw=;
	b=hpMH7qLCdA2LtkcqT2RTGjcCXr9mAvDsnIt30LqBbC4RMJelZ7+27F9TdCIQh9F54Iz0
	 Z7NFQOUeWo0n1NsrFwwBWFHJ8DW/ViNPhJjoXdvzcCDezxcUBhG+4w4Mac8WpE/97+i+r
	 aP9PJdCMwLZ+S39tr7W4a3DRwqURQl7TQli8zYsAYnnyRpEZO/jIc7vzzdMUoPl7qC5Kh
	 Gjob7vwpSrGUwXCKLr5kWlg6jEMLRaTc6e1meek5r6IPwU/WCJjPLhZiHi1/RxJmEu7WV
	 Rup1Iem+MHKewd79spp8RqI4nLngEHCgpaIqF5noiNK4e2yQv+drSrZf7qfoGktZxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErGQeodO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E6F606A31D;
	Tue, 15 Dec 2026 09:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErGQeodO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D3871F01564;
	Tue, 15 Dec 2026 09:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327394;
	bh=QgBRxHWambHqymKrvDtm4Y7B1SeEscodIVhuijTH9Kw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ErGQeodOktUDxdfjbQ2c3jO1Hh8+3iC4RnkZz8wKDQvs4Xx59pZmSdtoGk4Orxhw0
	 z4/bKY7xkhPSysnUX3eb9QHWM7mOv0CEBpY5ygtw29KwNiukQ9AiXIZvxDUYa8cHFe
	 J1DYv58qFQbRyJxzaxDMF5Ps8KDOygrrmuXJs5xOYI5UD1olJGwuldib1I9Qi0IJ0G
	 7O/IpKvg/NKQ8rkEWkUkVoKxDyboxgbwYtswO4U3A4bPwg1oL7wXNxsIt4U06ijk/H
	 5eVdoQiI7qr/9SLF3v/qbaRir1J6FTTm9ptzESUF+okJhjO94+krh9QL62jFgPaSGS
	 r8+0+rKi6laAQ==
Message-ID: <sashiko-outbox-270319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261215-rb2-bt-fix-v2-2-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
 <20261215-rb2-bt-fix-v2-2-4917e6ff4a5d@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 09:36:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: qcom: msm_pinmux_free() clears func_muxed unlocked
  and races with mux
- [Medium] pinctrl: qcom: missing gpio_disable_free clears func_muxed on
  GPIO release
--

commit cf81a0050c808b5fcc4f7d3cc080b8a1008a2b69
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

This commit tracks pins that pinctrl has muxed to a non-GPIO function in
a func_muxed bitmap and logs a warning if an IRQ request remuxes one of
them back to GPIO.

> diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pi=
nctrl-msm.c
> index 7230780ee8d29..793a525d61dbf 100644
> --- a/drivers/pinctrl/qcom/pinctrl-msm.c
> +++ b/drivers/pinctrl/qcom/pinctrl-msm.c

[ ... ]

> +static int msm_pinmux_free(struct pinctrl_dev *pctldev, unsigned int off=
set)
> +{
> +	struct msm_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
> +
> +	clear_bit(offset, pctrl->func_muxed);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can msm_pinmux_free() race with concurrent muxing and clear func_muxed for
an active pin?

The commit message says func_muxed is updated under the same lock as the
mux register, but msm_pinmux_free() clears the bit without pctrl->lock.
Even with pctrl->lock, pin_free() in drivers/pinctrl/pinmux.c drops
desc->mux_lock before calling ops->free():

CPU0                              CPU1
pin_free()
  desc->mux_owner =3D NULL
  unlock(&desc->mux_lock)
                                  pinctrl_select_state()
                                    pin_request()
                                    msm_pinmux_set_mux()
                                      set_bit(pin, func_muxed)
  msm_pinmux_free()
    clear_bit(pin, func_muxed)    <-- clobbers CPU1's bit

CPU1's active non-GPIO pin is then left untracked, so a later
msm_gpio_irq_reqres() silently remuxes it to GPIO without warning.

[ ... ]

> @@ -289,6 +320,7 @@ static int msm_pinmux_request_gpio(struct pinctrl_dev=
 *pctldev,
> =20
>  static const struct pinmux_ops msm_pinmux_ops =3D {
>  	.request		=3D msm_pinmux_request,
> +	.free			=3D msm_pinmux_free,

[Severity: Medium]
Does leaving .gpio_disable_free unset cause GPIO release to clear
func_muxed on a pin that is still muxed to a non-GPIO function?

msm_gpio_template uses gpiochip_generic_free(), which reaches pin_free()
in drivers/pinctrl/pinmux.c.  Because ops->gpio_disable_free is NULL,
pin_free() falls through to ops->free() and runs msm_pinmux_free().

Even with .strict =3D true, a pin can hold both desc->gpio_owner and an
active non-GPIO mux if a GPIO is requested while desc->mux_setting is
NULL, since pin_request() then allows a later pinctrl state to mux it.

When that GPIO is later freed, pin_free() clears func_muxed while the
non-GPIO mux remains active, so a subsequent msm_gpio_irq_reqres()
silently remuxes the pin without warning.  Providing a no-op
.gpio_disable_free callback would avoid clearing func_muxed on release.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rb2-bt-fix=
-v2-0-4917e6ff4a5d@oss.qualcomm.com?part=3D2
