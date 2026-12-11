Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020523;
	b=mPbOEi5EJ3R3oR8eRRmm24qSuo/8eO41+zOf9/gBSFSILnUZA/F4M19gYVaPi0+5gDgK
	 +Esen5OWtv5uqD/P2W4YJMCLhSi5Gr0AxNE9C19qr35hR4TyaEsz87dc6NPhjm4pHfETm
	 Z0v7rexqcL/ALI3feRHTl0w6SjeFjWDO72dtbNHxpu7iqLVa/v6hxifI+jITmerCCBUHV
	 5CQtzv525liGBsmSr42zvI6dkDwmthgSeupD3ErDvyeNUIoszc6TUNiQkv16tIPcILpNo
	 2lLfzIJQI5dGN6CzEJGp6pGmJRvg0nonLMwFufREqA9aDQZk+9Umu05BwyiRFZAYyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N8VvAlqpoL/v94tZYV/rhoNOr421Ve6GHeunxzSxC90=;
	b=og1F3+dKxVXQFP5ANdjtsZaq18trfPpkFAgL1nsQy11UvMZ3nGJNEk2rKgkM3cF1lckZ
	 EXZM/5qCHlzJaNMRqiXC2w3jgrQAW9+loq//jXSWaRKZoDVGiO3hlMQMc4Pw6BS9UtJef
	 KUYzB1egw6QpUQyHlc0b855vNJGVmsNNN61eYVTnoUXWqPWFWzyGqLKR0EkbhX48eJIQj
	 jXMsl7/O4uGvfhDy4qV26k6U3YOJj9WAOcygrvcrFfjVxn1x9mhe9R/Ro/mIHJYQjj9el
	 XnqPS2xumH9NUAgrhn6a4cBqwmCIxl0BVw2/qz39+n+cjqWKX0rSPyP294kBoA+WV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PJc9pHH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC165606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 20:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJc9pHH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57D21F01562;
	Fri, 11 Dec 2026 20:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020522;
	bh=N8VvAlqpoL/v94tZYV/rhoNOr421Ve6GHeunxzSxC90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJc9pHH/o75WE873mL85zKWITBy6uPL7PcjDENy7e+ByeIxJSD90gMv6xRA6mPmhi
	 LyNvrDVCmKeK5suyKBv11shPC87DEm0K+QO4BvNhGDlUelRdBo2r5BPsy6yatGEPKx
	 LAEUZRy/thkBqLwwo3RSQbnuW5EYh0QZjuxFjlr/E0B5yxf5T0diN5XY4goj9+7m2F
	 JSke1/Og3nFjwQtUSy8OSVSB5DQPUDv7xmn529jTYIOTlrTfwaTnzjiKkoBTIdevx6
	 38MbSVxvgoTQwwIrsnDJ4N0SJUhHvnNO3ic6cmVG+J0j9jOOX4HGjF3yL9Y9OqTSlQ
	 FzwIGT8zTHRxw==
Message-ID: <sashiko-outbox-264517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/8] i2c: qcom-geni: Use geni_se_set_rate() for
 setting source clock frequency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-8-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-8-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 20:22:02 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] i2c: qcom-geni: sa8255p firmware OPP ABI break and unreachable
  32 MHz clock
- [High] soc: qcom: geni-se: OPP level vs freq mismatch on SCMI perf
  domains
- [High] i2c: qcom-geni: per-transfer geni_icc_set_bw_ab() triggers RPMh
  sync stalls
- [Medium] i2c: qcom-geni: missing rollback in
  geni_i2c_runtime_suspend() on rate error
- [Medium] i2c: qcom-geni: power_on() leak in geni_i2c_runtime_resume()
  on rate error
- [Medium] i2c: qcom-geni: GPI DMA leak in geni_i2c_probe() if
  clk_map_idx fails
- [Medium] i2c: qcom-geni: redundant per-transfer geni_se_set_rate() in
  xfer hot path
- [Low] i2c: qcom-geni: unused set_rate field left in struct
  geni_i2c_desc
--

commit dfc677b81c922852bbdf85290992d0f16719945e
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

This commit switches source clock rate programming in i2c-qcom-geni to
geni_se_set_rate(), removes the per-platform set_rate callbacks, and
invokes qcom_geni_i2c_conf() directly on all platforms during transfers.

> diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-=
qcom-geni.c
> index 63a97fac757c9..1f0deed4133c1 100644
> --- a/drivers/i2c/busses/i2c-qcom-geni.c
> +++ b/drivers/i2c/busses/i2c-qcom-geni.c

[ ... ]

> @@ -252,14 +251,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev=
 *gi2c)
>  	return -EINVAL;
>  }

[Severity: Medium]
Can geni_i2c_probe() leak the GPI DMA channels when geni_i2c_clk_map_idx()
fails?

After commit "i2c: qcom-geni: Use common GENI resource initialization
helper", geni_i2c_clk_map_idx() runs after geni_i2c_init(), which requests
non-devm TX and RX channels via setup_gpi_dma() in GPI mode.  Unlike the
i2c_add_adapter() error path right below it, the geni_i2c_clk_map_idx()
error path returns without calling release_gpi_dma(gi2c).  As a minor
detail, that dev_err_probe() also formats unsigned gi2c->clk_freq_out with
%d instead of %u.

> =20
> -static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
> +static int qcom_geni_i2c_conf(struct geni_se *se)
>  {
>  	struct geni_i2c_dev *gi2c =3D dev_get_drvdata(se->dev);
>  	const struct geni_i2c_clk_fld *itr =3D gi2c->clk_fld;
>  	u32 val;
>  	int ret;
> =20
> -	ret =3D dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
> +	ret =3D geni_se_set_rate(&gi2c->se, gi2c->src_freq);
>  	if (ret)
>  		return ret;

[Severity: High]
Does passing gi2c->src_freq to geni_se_set_rate() mismatch OPP performance
levels against OPP frequencies on SCMI perf domains?

In commit "soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock
frequencies from perf OPP table", geni_se_domain_attach() fills
se->clk_perf_tbl[] with opp->level:

drivers/soc/qcom/qcom-geni-se.c:geni_se_domain_attach() {
	...
	for (i =3D 0; i < num_opps; i++) {
		opp =3D dev_pm_opp_find_level_ceil(perf_dev, &level);
		if (IS_ERR(opp))
			return PTR_ERR(opp);

		se->clk_perf_tbl[i] =3D level;
	...
}

However, geni_se_set_rate() calls dev_pm_opp_set_rate(), which looks up
OPPs by opp->rates[0] via _find_freq_ceil().  In scmi_dvfs_device_opps_add(=
),
SCMI scales data.freq by mult_factor (defaulting to 1000) or uses
indicative_freq, so whenever mult_factor !=3D 1 or level_indexing_mode is
enabled, opp->level and opp->rates[0] diverge and probe either fails with
-EINVAL or silently selects the wrong OPP.  Should geni_se_domain_attach()
iterate with dev_pm_opp_find_freq_ceil() instead?

[Severity: Medium]
Is calling geni_se_set_rate() inside qcom_geni_i2c_conf() on every transfer
redundant now that geni_i2c_runtime_resume() restores gi2c->src_freq?

gi2c->src_freq is fixed at probe, so every geni_i2c_xfer() now takes the
global opp_table_lock and CCF prepare_lock mutexes on clock-managed
platforms.  On clockless sa8255p_geni_i2c perf domains,
opp_table->current_rate_single_clk remains 0, so dev_pm_opp_set_rate() sets
forced =3D true and bypasses _set_opp()'s early return on every transfer,
causing per-transfer genpd_lock() contention.

[ ... ]

> @@ -1046,7 +1045,7 @@ static int geni_i2c_xfer(struct i2c_adapter *adap,
>  		return ret;
>  	}
> =20
> -	ret =3D gi2c->dev_data->set_rate(&gi2c->se, gi2c->clk_freq_out);
> +	ret =3D qcom_geni_i2c_conf(&gi2c->se);
>  	if (ret)
>  		goto out_pm;

[Severity: High]
Does running geni_icc_set_bw_ab() from qcom_geni_i2c_conf() on every
geni_i2c_xfer() introduce a hot-path latency regression?

gi2c->clk_freq_out never changes after probe, yet icc_set_bw() has no
unchanged-bandwidth fast path: each call acquires the global icc_bw_lock
and bcm_voter->lock and submits synchronous RPMh TCS batches via
qcom_icc_bcm_voter_commit().  Moving the constant bandwidth vote back to
probe avoids three synchronous RPMh transactions per I2C transfer.

[ ... ]

> @@ -1288,7 +1287,7 @@ static int geni_i2c_runtime_suspend(struct device *=
dev)
>  		}
>  	}
> =20
> -	return dev_pm_opp_set_rate(dev, 0);
> +	return geni_se_set_rate(&gi2c->se, 0);
>  }

[Severity: Medium]
If geni_se_set_rate(&gi2c->se, 0) fails here, does runtime suspend leave
the IRQ disabled and power_off() unrolled?

When runtime_suspend returns an error, rpm_suspend() reverts the device to
RPM_ACTIVE.  Without calling power_on() and enable_irq(gi2c->irq) on this
error path, subsequent transfers skip runtime resume and access unclocked
registers with the IRQ still disabled.

> =20
>  static int geni_i2c_runtime_resume(struct device *dev)
> @@ -1303,7 +1302,7 @@ static int geni_i2c_runtime_resume(struct device *d=
ev)
>  	}
> =20
>  	if (gi2c->src_freq) {
> -		ret =3D dev_pm_opp_set_rate(dev, gi2c->src_freq);
> +		ret =3D geni_se_set_rate(&gi2c->se, gi2c->src_freq);
>  		if (ret)
>  			return ret;
>  	}

[Severity: Medium]
Does returning directly on geni_se_set_rate() failure leak the resources
activated by gi2c->dev_data->power_on()?

Because runtime PM keeps the device suspended when resume fails,
geni_i2c_runtime_suspend() will not run to undo power_on(), leaking clock
and interconnect enable counts and leaving pinctrl active.

[ ... ]

> @@ -1349,7 +1348,6 @@ static const struct dev_pm_ops geni_i2c_pm_ops =3D {
> =20
>  static const struct geni_i2c_desc geni_i2c =3D {
>  	.resources_init =3D geni_se_resources_init,
> -	.set_rate =3D qcom_geni_i2c_conf,
>  	.power_on =3D geni_se_resources_activate,
>  	.power_off =3D geni_se_resources_deactivate,
>  };
> @@ -1358,14 +1356,12 @@ static const struct geni_i2c_desc i2c_master_hub =
=3D {
>  	.no_dma_support =3D true,
>  	.tx_fifo_depth =3D 16,
>  	.resources_init =3D geni_se_resources_init,
> -	.set_rate =3D qcom_geni_i2c_conf,
>  	.power_on =3D geni_se_resources_activate,
>  	.power_off =3D geni_se_resources_deactivate,
>  };
> =20
>  static const struct geni_i2c_desc sa8255p_geni_i2c =3D {
>  	.resources_init =3D geni_se_domain_attach,
> -	.set_rate =3D geni_se_set_perf_opp,
>  };

[Severity: High]
Does removing .set_rate =3D geni_se_set_perf_opp from sa8255p_geni_i2c break
the firmware OPP ABI for existing qcom,sa8255p-geni-i2c platforms?

Commit 10e74f4c5046 ("i2c: qcom-geni: Enable I2C on SA8255p Qualcomm
platforms") established that SCMI perf domains on qcom,sa8255p-geni-i2c
expose I2C bus frequencies (100 kHz, 400 kHz, 1 MHz) and the driver calls
geni_se_set_perf_opp() without programming SE_GENI_CLK_SEL,
GENI_SER_M_CLK_CFG, or SE_I2C_SCL_COUNTERS.  Unconditionally calling
geni_i2c_clk_map_idx() and qcom_geni_i2c_conf() now expects 19.2 MHz or
32 MHz source clock OPPs and fails probe with -EINVAL on deployed
SA8255P/SA8797P firmware.

Even with updated firmware exposing SE source clock OPPs,
geni_i2c_clk_map_idx() checks clk_get_rate(gi2c->se.clk) =3D=3D
GENI_SE_CLK_32MHZ, and since geni_se_domain_attach() leaves se->clk NULL,
clk_get_rate(NULL) always returns 0 and 32 MHz mode is unreachable.

[Severity: Low]
Now that all .set_rate initializers and the sole caller are removed, can
the unused set_rate member also be dropped from struct geni_i2c_desc?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D8
