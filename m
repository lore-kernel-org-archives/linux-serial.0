Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529990;
	b=Ef2gnUDxIVnaxagBPYUOP+Br2cYS/DGpSl5XZK0MRt6LD2XxqWmazq4Wb1ZVqhIE8MnZ
	 rYw/h+LxtaXgwSA1+Hk8afwefF64RkrPpI9IEO9r48HmWUm3APQ3X7dsL2b0gnrtLWnjt
	 n6VKWvuvIVy7bi0jq4cqumHqL/FgRRBzlBm/9jE6/LD0aexoMkTDj5sNADdIHQrZIYpGk
	 JVLjb4r2omJGjdvPONVDQI/PhzVXtzakMhWUQjjdRts73V5VK0Eufx6WEOKg5RhZgPNUL
	 10NoXWCMJrxuqmXDRYzUTPELdULf0G3Vxu/P+i6fHvS1NwLtXTtLMivgzCcooWYoSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NwYnIMpIDjJIoG/ntfwvYxIwj+15Mt8teAgYfr5szto=;
	b=Ptqj6TFEH4G6fDJjbsx2F6z8Ez38r5Bbz+YF/ikOzfsuHcrmM5zD7s4lRLPYTNlVvL18
	 LJYSkbLVEWgTGSd9kz1c7WIU+oIIPmdqB1WhsdQPACdI3k68AWLmw2+6p6iCBj6pM0vjW
	 HwFw8lqGzCRj8uSjxaS6Gy/9nTmxDz1WyvhPNkiAxbGoHmhGgXOz5IGTJl/I17L3vUVYl
	 Wpw/RttQyT4h2GGKMgwGVmzY0WCg4VqXFzoRKB4EFZfcq87BNjGAqUrUIslKINk7HSo7t
	 wicgz+1JbyV72YsnQ9T+mytv/6Pxu7vjuSqSJshTNbWPb0tQMrjZtT6DrV2H41OZfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTC6FDf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BA5606A32D;
	Thu, 17 Dec 2026 17:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTC6FDf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D151F000DA;
	Thu, 17 Dec 2026 17:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529990;
	bh=NwYnIMpIDjJIoG/ntfwvYxIwj+15Mt8teAgYfr5szto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jTC6FDf9S6Q7jeeZAzNSdX5aIEhY4hiq6oYyQTyPil6W7evpgho8/7urvYgHCbNrW
	 H8n7/jK62KP8jiopDxQuKdsk7OA++mZYbYRmr/bHBJWzvvVifmv13kU2EqZVvosINz
	 2vktxUc4FBGS/U/NWTcET48D3AUZa02Acmy0+JkY/Djln62RIVFimGHFqDAehmAx7g
	 sZwicMwfZY4oqQ4rmS1suenCYJ8yoonWPxS4ATb/pr9aYTjdQt95RZjqzs+dzQOFH5
	 aI0nvlj/my4HiJxyaX9eZD6IYhhKmZm1YXoaSd/RRS1Z6HPJQI3xQTrnUDDOIW/EVj
	 +ZJzcBWxMISRQ==
Message-ID: <sashiko-outbox-275833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-rb2-bt-fix-v3-2-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-2-e7cffd2cbdb8@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 17:53:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pinctrl: qcom: stale func_muxed after msm_pinmux_free()
  causes false dev_WARN
- [Low] pinctrl: qcom: unchecked u8 mux_claims decrement in
  msm_pinmux_free()
--

commit 3ce3217d3eda2562fea61b095468850128a4260d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

This commit tracks pinctrl mux claims and non-GPIO muxed pins in
pinctrl-msm and emits a warning if an IRQ request remuxes a claimed
non-GPIO pin to GPIO.

> diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pi=
nctrl-msm.c
> index 7230780ee8d29..9d856ad6bc647 100644
> --- a/drivers/pinctrl/qcom/pinctrl-msm.c
> +++ b/drivers/pinctrl/qcom/pinctrl-msm.c

[ ... ]

> +static int msm_pinmux_free(struct pinctrl_dev *pctldev, unsigned int off=
set)
> +{
> +	struct msm_pinctrl *pctrl =3D pinctrl_dev_get_drvdata(pctldev);
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&pctrl->lock, flags);
> +	pctrl->mux_claims[offset]--;
> +	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
> =20
>  	return 0;
>  }

[Severity: Medium]
Should msm_pinmux_free() clear the func_muxed bit when mux_claims[offset]
drops to zero?

If a pin previously muxed to a non-GPIO function is released, func_muxed
remains set.  When pinmux_enable_setting() later claims that pin for a
gpio or egpio state, msm_pinmux_request() increments mux_claims[offset]
and drops pctrl->lock before msm_pinmux_set_mux() clears func_muxed:

CPU0                                CPU1
pinmux_enable_setting()
  pin_request()
    msm_pinmux_request()
      mux_claims[pin]++ (0 -> 1)
                                    msm_gpio_irq_reqres()
                                      msm_pinmux_mux_pin(..., true)
                                        stolen =3D true  <-- false dev_WARN=
()
  ops->set_mux()
    msm_pinmux_mux_pin(..., false)
      clear_bit(pin, func_muxed)

This fires a spurious dev_WARN() even though pinctrl is moving the pin to
gpio or egpio, and would turn into a spurious IRQ rejection once warnings
become errors.  Clearing func_muxed when mux_claims[offset] reaches zero
closes this window while preserving the bit across overlapping handoffs.

[Severity: Low]
Can pctrl->mux_claims[offset] underflow to 255 here if pin_request() races
on a reserved pin?

In drivers/pinctrl/pinmux.c, pin_request() drops desc->mux_lock after
incrementing desc->mux_usecount and before calling ops->request(), while
desc->mux_setting is still NULL.  Two concurrent pinmux_enable_setting()
calls for the same invalid pin (!gpiochip_line_is_valid()) can interleave:

CPU0                                CPU1
pin_request()
  desc->mux_usecount++ (0 -> 1)
  unlock(desc->mux_lock)
                                    pin_request()
                                      mux_setting =3D=3D NULL -> gpio_ok =
=3D true
                                      desc->mux_usecount++ (1 -> 2)
                                      return 0
  msm_pinmux_request() -> -EINVAL
  desc->mux_usecount-- (2 -> 1)
                                    pin_free()
                                      desc->mux_usecount-- (1 -> 0)
                                      msm_pinmux_free()
                                        mux_claims[pin]--  <-- 0 -> 255

Once wrapped to 255, mux_claims[offset] stays non-zero, corrupting claim
accounting for that pin and risking spurious dev_WARN() splats on later
IRQ requests.  Guarding the decrement (or fixing the race in
pin_request()) avoids the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-rb2-bt-fix=
-v3-0-e7cffd2cbdb8@oss.qualcomm.com?part=3D2
