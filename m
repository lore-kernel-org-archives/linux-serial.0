Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017246;
	b=XH4iVYLaQFHPV2SntnF0wYmthStNCM8JcDMwDj3c65cED1XPLVAvkNmgJIOhp8fnRiS9
	 NckU8qdI0GrwFb7FhYTR6eDx1d9ZP/cESPmr90LFYrsGtyEDo1MbEVhV46NuXUMxDJrmB
	 M+1quDXC1W1oR4wvZMoYM6N0+SoxKbCH2SjVvOHrohE+qJgHEyhdgHGxR04AcpGbdPAVE
	 68Jz64BguP98YZYGdtR3WV60KHAHIIMHYdQGtTGPxl6iAr93GRxRd8mb4zIDhqhwW0KDL
	 ZCJvCcGiH9Si7ZuGwBHlSo5rzjh5eOW1GFzfORQWuhCJJZUNvnn7CuAAKfTpbb7+6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IGwBcc5kEDwlIUaw/HTY510p2/3qQP/BeKwSumDvVm8=;
	b=GjGA2HqwLzOw3hNx/DoHZX0JPMhatDTNRyJwmifOafkTY61/EmJHANNH1vD5w6fonv47
	 Tg6u3tAAk30SvmiSIYZS4Fl9akVEY6WeCW3EQzSxnhqYxEXtXT82lo/hvNBfrIsPdR6eG
	 zk+LYp7XxHlXpqPPKWtFOlybw/rpfWP0rVyiuNE9m/69V/tCWEv7pl57F2iKdj6lbAuwy
	 oZVNasK8vx0LZFc+7vwGmcLIB9j13DbCVJroJgPp5LpaPQAEFUpq+FEzeVJ66gEU23TxM
	 D4kum0TK84+TYtWSyoy2iWdGvWbzNHAYT+3pcaV0hD/z3Yq8Ywr55elSAFsCGpMN75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTXY7CRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63D6606A329
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 19:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTXY7CRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464E41F01563;
	Fri, 11 Dec 2026 19:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017246;
	bh=IGwBcc5kEDwlIUaw/HTY510p2/3qQP/BeKwSumDvVm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bTXY7CRdsMEWejrIphWhf9eMouCvZsleTWxpGOg8UikAAxg/CbskUl/uiJ8IeHflF
	 dz/0C2lvA0ZHJ0aiBgXNr8PZo+Hv0myegO4oVQL6xicsCuBvzqWAToU6CIOgNr7gpn
	 nVaGJnk8KJgLahIV8/iCC3WCQ+OlptKsaio/252DJVg0MeJGT2MtgoeB/QP7TnRhJn
	 4eckUwYhmZngA/36iVjTFwchc/DTdi3TroPqYKbKhiXY3dw7N3q/KiE3uEEuqpQ1jz
	 R90CEG3QIKCSwVR51sF63tIYamZ/eYz24TzcSYgLAbAYo/025bxNhmvs+9113FGGpP
	 BzTDYaSwApvJA==
Message-ID: <sashiko-outbox-264403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] spi: qcom-geni: Use geni_se_set_rate() for
 setting source clock frequency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-5-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-5-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 19:27:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] spi: qcom-geni: breaks SA8255P SCMI OPP firmware ABI in
  setup_se_xfer()
- [Medium] spi: qcom-geni: missing power_off() rollback in
  spi_geni_runtime_suspend()
- [Medium] spi: qcom-geni: missing power_on() rollback in
  spi_geni_runtime_resume()
- [Medium] spi: qcom-geni: OPP level vs frequency mismatch in
  get_spi_clk_cfg()
- [Medium] spi: qcom-geni: SA8255P uses OPP levels and allows 0 in
  clk_perf_tbl
--

commit ade100f08a3e0d0a8fd4a595fc6b20d39ebd1124
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

This commit switches the GENI SPI driver from dev_pm_opp_set_rate() to
geni_se_set_rate() in clock configuration and runtime PM callbacks, and
drops the per-SoC set_rate hook so SA8255P uses geni_spi_set_clock_and_bw().

> diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
> index 6dcaa31b3304e..66885cfc6e27f 100644
> --- a/drivers/spi/spi-geni-qcom.c
> +++ b/drivers/spi/spi-geni-qcom.c

[ ... ]

> @@ -154,9 +152,9 @@ static int get_spi_clk_cfg(unsigned int speed_hz,
> =20
>  	dev_dbg(mas->dev, "req %u=3D>%u sclk %lu, idx %d, div %d\n", speed_hz,
>  				actual_hz, sclk_freq, *clk_idx, *clk_div);
> -	ret =3D dev_pm_opp_set_rate(mas->dev, sclk_freq);
> +	ret =3D geni_se_set_rate(&mas->se, sclk_freq);
>  	if (ret)
> -		dev_err(mas->dev, "dev_pm_opp_set_rate failed %d\n", ret);
> +		dev_err(mas->dev, "geni_se_set_rate failed %d\n", ret);
>  	else
>  		mas->cur_sclk_hz =3D sclk_freq;

[Severity: Medium]
Does get_spi_clk_cfg() mix OPP levels with Hz frequencies on SCMI
performance-domain platforms?

In commit "soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock
frequencies from perf OPP table", geni_se_domain_attach() fills
se->clk_perf_tbl[] using OPP levels rather than OPP frequencies:

drivers/soc/qcom/qcom-geni-se.c:geni_se_domain_attach() {
    ...
	level =3D 0;
	for (i =3D 0; i < num_opps; i++) {
		opp =3D dev_pm_opp_find_level_ceil(perf_dev, &level);
		if (IS_ERR(opp))
			return PTR_ERR(opp);

		se->clk_perf_tbl[i] =3D level;
		dev_pm_opp_put(opp);
		level++;
	}
    ...
}

In scmi_dvfs_device_opps_add(), opp->level differs from opp->rates[0]
whenever mult_factor !=3D 1 (which defaults to 1000) or level_indexing_mode
is enabled.  get_spi_clk_cfg() then matches speed_hz * mas->oversampling
against raw levels, computes wrong dividers, and passes an OPP level to
geni_se_set_rate() -> dev_pm_opp_set_rate(), which looks up OPPs by
opp->rates[0] and either picks the wrong OPP or fails with -ERANGE.

Additionally, if firmware advertises an OPP with level 0, storing 0 in
se->clk_perf_tbl[0] leads to a divide-by-zero in geni_se_clk_freq_match().
Populating se->clk_perf_tbl[] via dev_pm_opp_find_freq_ceil() in
geni_se_domain_attach() would keep the table and dev_pm_opp_set_rate()
consistently in Hz.

[ ... ]

> @@ -836,7 +834,7 @@ static int setup_se_xfer(struct spi_transfer *xfer,
>  	}
> =20
>  	/* Speed and bits per word can be overridden per transfer */
> -	ret =3D mas->dev_data->set_rate(&mas->se, xfer->speed_hz);
> +	ret =3D geni_spi_set_clock_and_bw(&mas->se, xfer->speed_hz);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can routing SA8255P SE-mode transfers through geni_spi_set_clock_and_bw()
trigger a divide-by-zero in geni_se_clk_freq_match()?

Unlike geni_se_clk_tbl_get(), geni_se_domain_attach() starts at level =3D 0
and does not reject a 0 entry, and SCMI performance-domain OPP registration
accepts perf_val =3D=3D 0.  When se->clk_perf_tbl[0] is 0, DIV_ROUND_UP(0,
req_freq) evaluates to 0 in geni_se_clk_freq_match() and tbl[i] / divider
divides by zero.

Previously, qcom,sa8255p-geni-spi used geni_se_set_perf_opp() here, which
looked up OPPs by frequency via dev_pm_opp_find_freq_floor().  Switching to
geni_spi_set_clock_and_bw() also exposes the opp->level vs opp->rates[0]
mismatch when SCMI mult_factor !=3D 1 or level_indexing_mode is active,
causing wrong dividers or -ERANGE from dev_pm_opp_set_rate().

[ ... ]

> @@ -1234,9 +1232,14 @@ static int spi_geni_runtime_suspend(struct device =
*dev)
>  {
>  	struct spi_controller *spi =3D dev_get_drvdata(dev);
>  	struct spi_geni_master *mas =3D spi_controller_get_devdata(spi);
> +	int ret;
> +
> +	ret =3D mas->dev_data->power_off ?
> +	      mas->dev_data->power_off(&mas->se) : 0;
> +	if (ret)
> +		return ret;
> =20
> -	return mas->dev_data->power_off ?
> -	       mas->dev_data->power_off(&mas->se) : 0;
> +	return geni_se_set_rate(&mas->se, 0);
>  }

[Severity: Medium]
Does spi_geni_runtime_suspend() leave the hardware powered off if
geni_se_set_rate(&mas->se, 0) fails?

On qcom,geni-spi, power_off() (geni_se_resources_deactivate()) selects
sleep pinctrl, disables clocks, and disables interconnect paths before
geni_se_set_rate(&mas->se, 0) is called.  If geni_se_set_rate() returns an
error such as -EBUSY, rpm_suspend() reverts the device to RPM_ACTIVE
without setting runtime_error.

Later SPI transfers then skip spi_geni_runtime_resume() and perform
unclocked MMIO accesses to se->base, or an autosuspend retry calls
power_off() a second time and underflows clock and ICC refcounts.  Calling
power_on() on error, or dropping the rate before power_off() and restoring
mas->cur_sclk_hz if power_off() fails, would keep runtime PM state in sync
with the hardware.

> =20
>  static int spi_geni_runtime_resume(struct device *dev)
> @@ -1251,10 +1254,7 @@ static int spi_geni_runtime_resume(struct device *=
dev)
>  			return ret;
>  	}
> =20
> -	if (mas->se.has_opp)
> -		return dev_pm_opp_set_rate(mas->dev, mas->cur_sclk_hz);
> -
> -	return 0;
> +	return geni_se_set_rate(&mas->se, mas->cur_sclk_hz);
>  }

[Severity: Medium]
Does spi_geni_runtime_resume() leak the resources enabled by power_on() if
geni_se_set_rate() fails?

When geni_se_set_rate(&mas->se, mas->cur_sclk_hz) returns an error,
rpm_resume() reverts the device status to RPM_SUSPENDED while the
interconnect paths, clocks, and default pinctrl activated by
geni_se_resources_activate() remain enabled.  Removing the mas->se.has_opp
guard exposes this missing power_off() rollback on non-OPP qcom,geni-spi
platforms as well.

[ ... ]

> @@ -1296,14 +1296,12 @@ static const struct dev_pm_ops spi_geni_pm_ops =
=3D {
> =20
>  static const struct geni_spi_desc geni_spi =3D {
>  	.resources_init =3D geni_se_resources_init,
> -	.set_rate =3D geni_spi_set_clock_and_bw,
>  	.power_on =3D geni_se_resources_activate,
>  	.power_off =3D geni_se_resources_deactivate,
>  };
> =20
>  static const struct geni_spi_desc sa8255p_geni_spi =3D {
>  	.resources_init =3D geni_se_domain_attach,
> -	.set_rate =3D geni_se_set_perf_opp,
>  };

[Severity: High]
Does dropping geni_se_set_perf_opp from sa8255p_geni_spi break backwards
compatibility with existing SA8255P and SA8797P firmware?

Commit b3e1d0948ca9 ("spi: qcom-geni: Enable SPI on SA8255p Qualcomm
platforms") defined the qcom,sa8255p-geni-spi contract (used in
lemans-gearvm.dtsi and nord-gearvm.dtsi) so that setup_se_xfer() passes
xfer->speed_hz to geni_se_set_perf_opp() without touching SE_GENI_CLK_SEL
or GENI_SER_M_CLK_CFG.  With set_rate removed, setup_se_xfer() now calls
geni_spi_set_clock_and_bw(), reinterpreting SCMI OPPs as SE source clocks
and unconditionally overwriting SE_GENI_CLK_SEL and GENI_SER_M_CLK_CFG.

On existing firmware that treats SCMI OPPs as SPI bus frequencies and
programs the SE clock mux and divider internally, this clobbers the
firmware divider configuration and drives the SPI bus at the wrong
frequency.  In addition, writing the sorted SCMI OPP index idx into
SE_GENI_CLK_SEL and into peripheral.clk_src in setup_gsi_xfer() assumes
sorted SCMI OPP indices match hardware DFS clock-select indices 1:1, which
breaks if firmware exposes only a subset of DFS entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D5
