Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018387;
	b=Hc0Vipe1FSCCHwGColmqauwNGoTFFz2Zx6wznuR2NlHuDcEPp9OI3cXZ7C9IzuSQbPuC
	 wE4DPbKBKJuAx4M2n0EazdA4jdT3zfPusHv5/wb5sTtg+l3yxujxcUpN2rUh3eKdZN8jL
	 h7bxLPLaXrOmhQ75cSnukFuiAW9Yx1dSUm8I5sVpxRGqnLdFV+7qiBZ0Je5VqSWfDhOb+
	 9+uTc2/mYjwu8F4l1NcOkv3tBO7vuuMizTGi999yT7Xp8JbdiTWg8ngfrbxijZLLuHFrc
	 4Sz5pCkRfZUr4wA1oJJnMRYRKBO+EKRUKsUCWLtHGydzQ1mpYz+X8tOF6V5IbRo4K3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JqpuIR7qCs7xG+4X8iMyg0PI1I40g4KFEjSaL5o97bI=;
	b=dUGPlJppux4P0JTIaT4WFUUuFTv6ouL5NmKAWwYMkwPR3Av3/maP47uXeRTYecj+ciFV
	 fWSMdnKkQ0O3RNQ04DHLptwfjNl3JMB48Q7zX7VZljeSuXgDfrA+V1xBNrxJ6esSvOnSk
	 Zl7rzLLC695eIPq+whtOnI6ZOt8Usuxr/gOCJ/1Mh9LBqLuBOyn5NIcT5LHI989wI7XFa
	 ffAkcmTf/Y9iJu3kVKWnA8RU921DEPBbtdMpOv9e6OGwLFcFTFvs7sA+Saqx4j2EquK95
	 40QVDo+Xk5syBCebXFNF6sZidONdqyPlAsCoSi01oZ3xb4/L7pNar5kupEtZHPT4zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+SvNV0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37332606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 19:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+SvNV0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32521F01562;
	Fri, 11 Dec 2026 19:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018386;
	bh=JqpuIR7qCs7xG+4X8iMyg0PI1I40g4KFEjSaL5o97bI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+SvNV0iaQxLzwoSSXxvaqr1eiHy1As9WpaJygeipW1ZN5+mCDpSwxGOxpfyAPQ7K
	 fJCnGl598bO1wn+TYjW2oYhovvdCe9UfPdonJITVtWOrr1+6NyhDUmJWRID7GfXwR+
	 IkMmwdo5VbQJg00d7D6l5S9EfwiY/jvZXRTY2rujRFjy/EV2t5NT/lxTQGS+BQFtu+
	 uwOIBmoZ8NHoRmakbeVNhthWvnPdNZ22ma9cMq1UF6h3ncSw9iHVFkE8nW054644tx
	 XddvIdlANUuKaI4LuYSCeO217EHIWWyPhXzA/A7SlVTSbpT+HkZakVZR74cqQ2X2I3
	 zAytA99NNONqA==
Message-ID: <sashiko-outbox-264454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/8] i2c: qcom-geni: Vote for SE clock rate using OPP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-6-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-6-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 19:46:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] i2c: qcom-geni: missing rollback in
  geni_i2c_runtime_suspend() on OPP error
- [Medium] i2c: qcom-geni: missing power_off() rollback in
  geni_i2c_runtime_resume()
- [Medium] i2c: qcom-geni: clocks enabled before OPP vote in
  geni_i2c_runtime_resume()
- [Medium] i2c: qcom-geni: redundant OPP rate vote per transfer in
  qcom_geni_i2c_conf()
- [Low] i2c: qcom-geni: geni_i2c_remove() may skip suspend and leak OPP
  vote
--

commit 5761dae3c2c9dbc489ce4a96c1822b12ad0503fb
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

i2c: qcom-geni: Vote for SE clock rate using OPP

This commit stores the matched SE source clock frequency in geni_i2c_dev and
votes for it via dev_pm_opp_set_rate() in qcom_geni_i2c_conf(), clearing and
restoring the vote in geni_i2c_runtime_suspend() and
geni_i2c_runtime_resume().

> diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-=
qcom-geni.c
> index 6779719bbefae..e678507438eff 100644
> --- a/drivers/i2c/busses/i2c-qcom-geni.c
> +++ b/drivers/i2c/busses/i2c-qcom-geni.c

[ ... ]

> @@ -255,6 +257,11 @@ static int qcom_geni_i2c_conf(struct geni_se *se, un=
signed long freq)
>  	struct geni_i2c_dev *gi2c =3D dev_get_drvdata(se->dev);
>  	const struct geni_i2c_clk_fld *itr =3D gi2c->clk_fld;
>  	u32 val;
> +	int ret;
> +
> +	ret =3D dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
> +	if (ret)
> +		return ret;
> =20
>  	writel_relaxed(gi2c->clk_idx, gi2c->se.base + SE_GENI_CLK_SEL);

[Severity: Medium]
Does calling dev_pm_opp_set_rate() on every transfer introduce unnecessary
global lock contention?

qcom_geni_i2c_conf() runs on every geni_i2c_xfer() even while the controller
is already runtime-active within its 250 ms autosuspend window.  Because
gi2c->src_freq is fixed after probe and geni_i2c_runtime_resume() already
restores the vote on wakeup, the per-transfer vote is redundant.

Although the OPP and clock frameworks short-circuit unchanged rates, each
call still acquires the global opp_table_lock mutex and the global CCF
prepare_lock mutex in clk_set_rate() or clk_round_rate(), serializing active
I2C transfers behind unrelated system-wide clock operations.

Voting once after geni_i2c_clk_map_idx() or gating the call on a cached sta=
te
(as in spi-geni-qcom.c) avoids this overhead.

[ ... ]

> @@ -1290,7 +1297,7 @@ static int geni_i2c_runtime_suspend(struct device *=
dev)
>  		}
>  	}
> =20
> -	return 0;
> +	return dev_pm_opp_set_rate(dev, 0);
>  }

[Severity: Medium]
Should this error path unwind power_off() and disable_irq() when
dev_pm_opp_set_rate() fails?

dev_pm_opp_set_rate(dev, 0) can return -EBUSY from _set_required_opps() when
lazy_linking_pending() is true.  On -EBUSY in rpm_suspend() (or any error in
pm_runtime_force_suspend()), runtime PM keeps the device RPM_ACTIVE with
runtime_error at 0 while clocks, interconnects, and the IRQ remain off.

The next geni_i2c_xfer() then skips geni_i2c_runtime_resume() and writes
SE_GENI_CLK_SEL in qcom_geni_i2c_conf() to unclocked hardware with the IRQ
disabled.

[Severity: Low]
Can geni_i2c_remove() leak the active OPP performance-state vote if runtime
suspend does not run?

geni_i2c_runtime_suspend() is the only place that drops the OPP vote, and
geni_i2c_remove() relies on pm_runtime_disable_action() to suspend the
device.  If userspace sets power/control to on, rpm_idle() returns -EAGAIN
and pm_runtime_disable() skips geni_i2c_runtime_suspend().

Neither OPP table teardown nor genpd_dev_pm_detach() clears a non-default
performance state, leaving genpd->performance_state elevated after unbind.

[ ... ]

> @@ -1304,6 +1311,12 @@ static int geni_i2c_runtime_resume(struct device *=
dev)
>  			return ret;
>  	}
> =20
> +	if (gi2c->src_freq) {
> +		ret =3D dev_pm_opp_set_rate(dev, gi2c->src_freq);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	enable_irq(gi2c->irq);
> =20
>  	return 0;

[Severity: Medium]
Will returning directly here leak the clocks, interconnects, and pinctrl
state enabled by power_on()?

geni_se_resources_activate() enables interconnects, prepares and enables the
clocks, and selects the default pinctrl state.  Because rpm_resume() leaves
the device in RPM_SUSPENDED on callback failure, geni_i2c_runtime_suspend()
will not run to release them unless power_off() is called on this error pat=
h.

[Severity: Medium]
Is enabling clocks in power_on() before dev_pm_opp_set_rate() safe on
platforms with required-opps?

During geni_i2c_runtime_suspend(), dev_pm_opp_set_rate(dev, 0) clears the
genpd performance state before genpd_runtime_suspend() saves rpm_pstate.  On
resume, genpd_runtime_resume() therefore only enforces enable_corner
(MIN_SVS) rather than restoring LOW_SVS.

On SoCs such as SM8550 and SM8650 whose operating-points-v2 entries require
LOW_SVS, power_on() then ungates the wrapper, SE, and core clocks while
RPMHPD_CX may still be under-volted.  Calling dev_pm_opp_set_rate() before
power_on() (and dropping the vote if power_on() fails) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D6
