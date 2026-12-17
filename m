Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529547;
	b=hwI2LFC/ItFNAuGGS20FynEDoKH0HIpWDpBD21iCultrx6g3mj1fbko8AWWboCbqIArG
	 X8WMyhAkJhXQmE9X4PR8eac3OHpYMCtyEe85P9+3QFgWP7BWHQXDSKIchiSraNM6rCisB
	 r5by7GEJfXPWYD3HrfzdCbxtFf62PgDI8FBcFJQfEcBbMYd5PboR/+FB1OmOhvpQWT6tl
	 Hvcc3uzHWQz2li5o7xgzfRNIM4PROl6y3VUhEhv4HceWNuTTovt0KL15LCgqDL+HoD+BG
	 RktLiZjPeOZ76cVOqSO9vhM+mjTwxC/B/iheETvb1SNlVWBtlicu8PhHcDRQG4/ZSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/0mhE+hXpTK+9UX01AKBZ0VhYOlwmHwRhvZTn7Pd2Wo=;
	b=j/6pVZrtSBAivUpVYgxzIODgyJeZ4+sLeWmovX758pGhratj+l0LrQUjUCgJ8efyBHF5
	 +AfSTY28xy33A7ZDW4k9gnnzAa8BaX3v46asjCy273FnA3ieP/9k3ScsNZbzOcxxXbunH
	 uXGpEUbeMngCyqVXh8ooMmunkzVNU55HZ+DR68/7TxwOD0llZ98EVCEoznRfAhF9qE2tu
	 BGuEdUKb1FoiU5tUSyAlUmFermZHYH/5I1P2nzJ71KaTkfK30nL24+AOhT8Yk3LVFOfAj
	 fX5odizowHKE3/AZttjatnJ32DyItTkYEkIz54sV4REkPWD48GNCgV8udtsOcROn/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4Wj8SzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C66A606A323;
	Thu, 17 Dec 2026 17:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4Wj8SzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64FD1F000D9;
	Thu, 17 Dec 2026 17:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529546;
	bh=/0mhE+hXpTK+9UX01AKBZ0VhYOlwmHwRhvZTn7Pd2Wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i4Wj8SzYUMZj+XZyFUQTJX8b/N/dOeAyPTh1UU3H3Ghxi5m06sjn/z60DAzklCP7i
	 MZ6HeNj8rk2K7KmPU5FMq1AjE7N1VNT7zvTkSttTOfd7sok+S9zOwqAAJMqvVxn5oz
	 DBCl7awlP/SnPMk1m+e4adgFn0Q8cqPxb9FVROMaUqFBtwLEPG2yfYWcz/CzQM08gi
	 hFJCGzEedl0L0Cv4w/Fv+sdA880fhi06JIAnxRy4DvfyrgZtio4EiE6/xGSc9CtYs6
	 htSLB43B9dfh0AAD8i6LYGvq7xYADf/WPltr+uhwoCTuZlAM3QE5d2ATOLlYGO25yI
	 oRukn8chL/4Og==
Message-ID: <sashiko-outbox-275809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 17:45:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: qcom-geni: sleep pinctrl check breaks SA8255P wakeup
  IRQ
--

commit 8c0ea6a6e820d8c7d9d0b13002fa7babb5b936c0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ

This commit checks for a "sleep" pinctrl state in qcom_geni_serial_probe()
and selects it before requesting the wakeup IRQ so that the subsequent
runtime resume restores the default pin state.  If no sleep state is
present, it warns and disables the wakeup IRQ.

> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/q=
com_geni_serial.c
> index 123d1395c7ce3..6b476b0471e3f 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c

[ ... ]

> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_=
device *pdev)
>  	if (ret)
>  		goto error;
> =20
> +	if (port->wakeup_irq > 0 &&
> +	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
> +				     PINCTRL_STATE_SLEEP) < 0) {
> +		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ=
\n");
> +		port->wakeup_irq =3D 0;
> +	}
> +
>  	if (port->wakeup_irq > 0) {
> +		/* The wakeup IRQ requires RX to be muxed to GPIO */
> +		ret =3D pinctrl_pm_select_sleep_state(&pdev->dev);
> +		if (ret)
> +			goto error;
> +
>  		device_init_wakeup(&pdev->dev, true);
>  		ret =3D dev_pm_set_dedicated_wake_irq(&pdev->dev,
>  						port->wakeup_irq);

[Severity: Medium]
Does this break the optional wakeup IRQ on SA8255P-family UARTs?

sa8255p_qcom_geni_uart_data is a non-console variant whose pinmuxing is
managed by SCMI firmware, with power_on and power_off left NULL.  Its
binding (qcom,sa8255p-geni-uart.yaml) allows an optional wakeup interrupt
while disallowing pinctrl-names.

On any SA8255P-family node with that wakeup interrupt,
of_property_match_string() fails in qcom_geni_serial_probe(), logs a
warning, and clears port->wakeup_irq.

In addition, qcom_geni_serial_runtime_resume() only calls
port->dev_data->power_on() when non-NULL, so selecting the sleep pinctrl
state here would not be undone on runtime resume for variants without
power_on.

Should both the sleep pinctrl check and pinctrl_pm_select_sleep_state() be
gated on port->dev_data->power_on?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-rb2-bt-fix=
-v3-0-e7cffd2cbdb8@oss.qualcomm.com?part=3D1
