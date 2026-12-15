Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327151;
	b=vFkBbLrlPNULmQqH0Q2OYsa/pGoL1pRNcXx6I4EupUebUt54XHuJNv3Q0y/jDvZHtfry
	 gQBiPGZ2Gk1KDjQGY6cO6HAUapeIQA0A4Li3eAmSN6WiP1IC4RLysN7ALxiFUf9BrhRqE
	 wo6tS4HLVkKLrPhnQFk0ZdxLa+7Uw6WkgHIEodrHm3FQy7fC/o9ZCUe28PvKGdR5j5bVH
	 HRa2ItVns8RwHdg73TZEF8IDAEMYa0yRKB+sj2R+y318fOYIbuP7dZDgwXUUuO3qxxu5q
	 miWBTvXRmOBcKXXYzYbZ9DM/7NWCFwjo8TPx52Sww09ZIVF56aKLadbTpdjwDPaYpdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IdzhFQhj/0p+JEARISKQ7jzNtZwI5szQxM4pd+dDZXw=;
	b=bbBagqqpiMvvvKZ8MAPM+ToSwduorJIpkdUjbTspuf/5UacqBknPo62IWlElXEuKYbM5
	 admMZ8n4g2zB2BPxOSYObKgRzxu+tcOmtW9MSQE6N07jx1ppusB9xGHKJamnsStJ693ke
	 WJHYSSBBKDfaY+D6Hhds26Bb6s/CYyIbKnDAVY4yxT6iYobl6tBYC6xugVmJKzhW2epRQ
	 I3WzXRERsQ/VsNATpvL3ESWymzKjC53SV5oJiyDGiJn9MOTT0qE6Q5YlqB0/pADgIcrUM
	 qWBDCllfuXX8I+K8kX+ZdWm8ZC1nX8HV01iVpRXBng3qfXSBIvweE2hCOqIdb26qIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF37AHo6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57017606A321;
	Tue, 15 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF37AHo6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4661F01564;
	Tue, 15 Dec 2026 09:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327151;
	bh=IdzhFQhj/0p+JEARISKQ7jzNtZwI5szQxM4pd+dDZXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HF37AHo6T496GSEcWcTtzfqST1LKX65DJTFuR+oXk9cv3To3Gx+HWqZBNL1Zr6i95
	 ArRrBae0PRSPMqPjG+KbAdX0s8kdxLmprVGnkcIgz5Vt6h9WAmTq97OF2EgIzzCivz
	 NfliLC14XFhdwSv6cg5kwnTOkY5hFSynpqrFXmJmbTgEZRpcr736snygoYVduDaBGq
	 VHPehnFjXfWGclJPcg1SeKJzS6dXmSDJ2+IapL1FZHBR4AheC6+wlaa55JuZzpVDhi
	 2z82Qn5gQJOZh048EGcdu7T2R5gUCPUtxHSpMU05h0SMTWsAZbENJobCGNT0Wpfqxk
	 6WqSu5CbdQvJw==
Message-ID: <sashiko-outbox-270314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
 <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 09:32:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] serial: qcom-geni: silent pinctrl no-op in probe() without
  sleep state
--

commit 7c61dc7a44c802ab3943d77bc368d7a0ded0a54f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ

This commit selects the sleep pinctrl state in qcom_geni_serial_probe()
before requesting the dedicated wakeup IRQ so the subsequent runtime
resume switches the pins back to the default state.

> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/q=
com_geni_serial.c
> index 123d1395c7ce3..35cf65c240de2 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c

[ ... ]

> @@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_=
device *pdev)
>  		goto error;
> =20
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
What happens here when a DT node defines a wakeup IRQ without a sleep
pinctrl state?

pinctrl_pm_select_sleep_state() calls pinctrl_select_bound_state(), which
silently returns 0 without changing pins->p->state when sleep_state is
missing.  dev_pm_set_dedicated_wake_irq() then muxes RX to GPIO via
msm_gpio_irq_reqres() behind pinctrl's back.

When pm_runtime_resume_and_get() later runs pinctrl_pm_select_default_state=
(),
pinctrl_select_state() sees p->state =3D=3D state and returns 0 without wri=
ting
the hardware, leaving UART RX permanently unable to receive data.

The qcom,serial-geni-qcom.yaml binding allows two interrupts with only a
default pinctrl state, and arch/arm64/boot/dts/qcom/shikra.dtsi already
defines uart2 that way.  Should probe check that a sleep state is present
when configuring wakeup_irq?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rb2-bt-fix=
-v2-0-4917e6ff4a5d@oss.qualcomm.com?part=3D1
