Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127459;
	b=5Hh1XGznt15j9jMcNZ/vKYkS1aHJgc6ERi+zrziO5JD6lBuYGvJSuchUEDA/tzxFlXVV
	 /9r2Z7OUJp3B5XbtZOyhj+M+guC8dzMn0sc7m+aTOvaAxWmNyiSlKCz4tuFmS5kzjEinD
	 hY7ygStJ3hRcj7ECEFesHjm0fMBo4zGBiDRsV0+GgIoCwRFn42IBbJm7UcUgjP8BMMcBU
	 pACKVURe4Y0jwg7J5OrmxCiTeq+uDsRvpetJy+RBmeCbDgMmci0aE+bL9k64vXWLm6Jvc
	 ymabmiaGUDG2CLLqd4VebF/aGaCwno5ISZz2s9Qilb+apslkkEyU4E1cvWmHcUDQrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Foi5KF27kabtQLIa5Gt+qJbmVQC1jhtbfczC3QpMTuA=;
	b=1zKE3VXSJeAU+87ykIxssdvkL4PpVmxkRxzcwa5oPQ/NMcIkGJcFHDp/nXQZW3WCXOpU
	 qaEgCl4e6JqFKwsfW0xUGHaMkzEHH3DwLklxKVeYQPiqlTU+Jby1qqfbs0n6rQePmgViZ
	 AMB9BVg/UpaQgVgMp//T+D5+HJ/2ItoczXOX1VfhP3af0ywvwpnI39z3osgiFOtX8qQNW
	 PpYbX/vWjUUZxZOYxAQ1HzzlTUOCfpP9EYxcL+XYdXTYYOiqGr1hhnXVI28OUFUZmxS7z
	 9XN+QabTQrS+50pqlwTKIXMNVIaeOHrJObUyO67gmx8KFTTiQGsGu6ZqHsonFYQ/kLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edhMgSv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DCF606A31A;
	Sun, 13 Dec 2026 02:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edhMgSv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C881F01562;
	Sun, 13 Dec 2026 02:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127459;
	bh=Foi5KF27kabtQLIa5Gt+qJbmVQC1jhtbfczC3QpMTuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=edhMgSv9HFL5DluZUQDdBwOYL2aZgAurchWSCADva+K6QZ2IyINN1DnDfvBffAwZA
	 ILI1oSHRK+D1qir6ASXQ6iB1OvWI30cujgbyjM+R7fedTLYgjwT+/glYxhe/h+bWP8
	 DKnZwBb+U4MxDSc6/+SETV1MGUMkjxW2HH65HQrjatvHprvsYUFCJjDK0a1bl8DaxY
	 WgtA2S4X9jULBWsam+Qy4ZUNeyrdVFC1Rp/Uvfz9SEPLLf2sk7hYGVlMRxeoOy2UWU
	 emicaL7+w4HaHLCLeTbpBKnJ5GBjlSANXdWbI6O6GJaf7j19S8GYCkThVXW311Jzhl
	 0WqbM/bD6p1NA==
Message-ID: <sashiko-outbox-266194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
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
Date: Sun, 13 Dec 2026 02:04:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] pinctrl: qcom: TOCTOU race between msm_gpio_irq_steals_pin() and
  remux
- [Low] pinctrl: qcom: msm_gpio_irq_steals_pin() ignores
  egpio_present/egpio_enable
--

commit 74046a01d391d0b7e7720f4a9feeeb49e5cc3bd3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

This patch adds msm_gpio_irq_steals_pin() and calls it in
msm_gpio_irq_reqres() to emit a dev_WARN() when requesting a GPIO IRQ
remuxes a pin that is already owned by another pinctrl function.

> diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pi=
nctrl-msm.c
> index 7230780ee8d29..1cae855b8525a 100644
> --- a/drivers/pinctrl/qcom/pinctrl-msm.c
> +++ b/drivers/pinctrl/qcom/pinctrl-msm.c

[ ... ]

> @@ -1230,6 +1231,21 @@ static int msm_gpio_irq_set_wake(struct irq_data *=
d, unsigned int on)
>  	return irq_set_irq_wake(pctrl->irq, on);
>  }
> =20
> +static bool msm_gpio_irq_steals_pin(struct msm_pinctrl *pctrl, unsigned =
int offset)
> +{
> +	const struct msm_pingroup *g =3D &pctrl->soc->groups[offset];
> +	u32 mask;
> +
> +	if (!g->nfuncs)
> +		return false;
> +
> +	mask =3D GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
> +	if ((msm_readl_ctl(pctrl, g) & mask) >> g->mux_bit =3D=3D pctrl->soc->g=
pio_func)
> +		return false;

[Severity: Low]
Does msm_gpio_irq_steals_pin() miss pins routed to eGPIO?

On SoCs with soc->egpio_func, msm_pinmux_set_mux() routes a pin to eGPIO by
clearing BIT(g->egpio_enable) when BIT(g->egpio_present) is set, without
changing the mux_bit field.  When msm_pinmux_request_gpio() runs, it sets
BIT(g->egpio_enable) back to 1 and reclaims the pin from eGPIO.

Because mux_bit often remains at gpio_func, checking only mux_bit returns
false before pinctrl_gpio_can_use_line() is consulted.  Checking
egpio_present and egpio_enable as in msm_gpio_dbg_show_one() would catch
eGPIO pins that have a GPIO owner set.

> +
> +	return !pinctrl_gpio_can_use_line(&pctrl->chip, offset);
> +}
> +
>  static int msm_gpio_irq_reqres(struct irq_data *d)
>  {
>  	struct gpio_chip *gc =3D irq_data_get_irq_chip_data(d);
> @@ -1241,6 +1257,9 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
>  	if (!try_module_get(gc->owner))
>  		return -ENODEV;
> =20
> +	if (msm_gpio_irq_steals_pin(pctrl, d->hwirq))
> +		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%lu to GPIO\n", d->hwirq=
);
> +
>  	ret =3D msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);

[Severity: Low]
Can msm_gpio_irq_steals_pin() race with concurrent pinctrl state changes
before msm_pinmux_request_gpio() writes ctl_reg?

msm_readl_ctl() runs without pctrl->lock or pctldev->mutex, and
pinctrl_gpio_can_use_line() drops pctldev->mutex and desc->mux_lock before
msm_pinmux_request_gpio() remuxes the pin:

CPU0                                CPU1
msm_gpio_irq_reqres()
  msm_gpio_irq_steals_pin()
    msm_readl_ctl() =3D=3D gpio_func
    return false
                                    pinctrl_select_state()
                                      pinmux_enable_setting()
                                        /* claims pin, muxes peripheral */
  msm_pinmux_request_gpio()
    msm_pinmux_set_mux(gpio_func)   <-- steals pin without warning

In the opposite direction, if gpiod_get() -> pin_request() sets
desc->gpio_owner before ops->gpio_request_enable() updates ctl_reg, CPU0
can read a stale non-GPIO ctl_reg, see desc->gpio_owner in
pinctrl_gpio_can_use_line(), and emit a spurious dev_WARN().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-rb2-bt-fix=
-v1-0-2921cff85262@oss.qualcomm.com?part=3D2
