Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013484;
	b=XW6jmNXzo0SXX17qH3YVJz9oXRjM+ctYN0cIqVnsrSiqLzeyF6530ks3GbkdQxLgaPtl
	 SDs77jgAaa65EynW70+HnUNDZ3VLUsqeppFKtC6TBmpvEVkQKlXpM6wsjZQdydYv7AzV+
	 SYKEpYUSn0ULnPqSvfvp8+xI5zowe73YHTCLlvav4oKNV6gmLW//YAF5EnHycLJogtP1C
	 0Qs1I+lSCwEHGuCrhRmisWOX/knQEJsYzHdSwpP71UFgwnapS4PayMyfqcPVonV/DmC7R
	 MLdQntVUF2zVaiEvycUBb7RMJIHcPWRmIywsEcxFuVMYJeiw/603hmj+s/3dK55GOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WgL9jwJJ5VCaprqNECJWfRF70lQ38rDWNSh2Ilq0lPE=;
	b=ttKgnHZxSpKdZDY5j0/tldnZFdTUqltd0Ux/5pwtyTzkA+7YC+OxAx0P6mWUHHMQ/NJ3
	 AXl4N3ANUISe45J8EAVijUxgzSicMW+gVu1o2v41bQQDEhdSqieoPQp+gbMufGSx6Ts/E
	 naOqFjM3G4QSo/Kxo6bqbVIg6wSuzmcb0sIX6rTgmoAPy7PrPXSjZepxdkym8uE+xxHae
	 P8OigRyV3zHlLvyc+VGanee06YnHD+xmxafdYoABE+1PXWLqGtiasY3mClPJMmQJVClNg
	 oXud6oCf0WFLqHEQc3WFgtA0sdXWLMC8WsmkI+WPp+Fzoy6kEQ5bRpEYeeRgOilmyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgNHJbkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9CD606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgNHJbkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36CBD1F0156E;
	Fri, 11 Dec 2026 18:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013484;
	bh=WgL9jwJJ5VCaprqNECJWfRF70lQ38rDWNSh2Ilq0lPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgNHJbkQgkMFnWcJjpkbHSHWhAELL5Imj88aZXg2ENOj1ZY/LTECoaV2/kxDiNgY0
	 GnOAgd5NSW/OIWRaGMBhDBItalY9LDbZgvx+6fa3hV9V1U317Lq0ghjGqtN3okeg7s
	 M0Dr3jaakT/pfQ93Ee+8C8m07E/7OEcm+7/NnNmx7Vp1difCn3GXD2bZOQIu+1pK00
	 PLStyE8zW1VAMxu0nHbnHk0tNr4flc7wn9YzDzbIgQH4DbM+sUWraLzfaT3XpUrPGk
	 Gln+t5o+bYPmQO3PA/vFUvLYxe6lLSFiJ06bqwLQUP7YzeyD+cfxhZB7H+QPpHOnxx
	 IGCejErFuGQog==
Message-ID: <sashiko-outbox-264284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/8] soc: qcom: geni-se: Add helper to set SE clock
 rate via OPP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-2-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-2-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 18:24:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: geni-se: OPP key mismatch in geni_se_set_rate() on
  perf domain
--

commit 38fa500e2582df16f0c235c4cb17470951e4eec7
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

soc: qcom: geni-se: Add helper to set SE clock rate via OPP

This commit adds geni_se_set_rate() to scale the SE source clock through
dev_pm_opp_set_rate(), selecting the performance power-domain device when
power domains are attached and falling back to se->dev otherwise.

> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni=
-se.c
> index 06d4e8e56ecbc..b9f6183b68fcd 100644
> --- a/drivers/soc/qcom/qcom-geni-se.c
> +++ b/drivers/soc/qcom/qcom-geni-se.c
> @@ -1166,6 +1166,28 @@ int geni_se_set_perf_opp(struct geni_se *se, unsig=
ned long clk_freq)
>  }
>  EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
> =20
> +/**
> + * geni_se_set_rate() - Set the SE source clock rate via the OPP framewo=
rk.
> + * @se: Pointer to the struct geni_se instance.
> + * @freq: The source clock frequency to set.
> + *
> + * Applies the given frequency through dev_pm_opp_set_rate(), targeting =
the
> + * perf domain device when the SE has power domains attached (firmware
> + * managed path), or se->dev otherwise (Linux clock managed path).
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int geni_se_set_rate(struct geni_se *se, unsigned long freq)
> +{
> +	struct device *perf_dev =3D se->dev;
> +
> +	if (se->pd_list)
> +		perf_dev =3D se->pd_list->pd_devs[DOMAIN_IDX_PERF];
> +
> +	return dev_pm_opp_set_rate(perf_dev, freq);
> +}

[Severity: Medium]
Does dev_pm_opp_set_rate() match the OPP key space stored in
se->clk_perf_tbl[] on firmware-managed platforms?

geni_se_domain_attach() populates se->clk_perf_tbl[] with opp->level via
dev_pm_opp_find_level_ceil(), whereas dev_pm_opp_set_rate() looks up OPPs
by frequency (opp->rates[0] via _find_freq_ceil()).

In scmi_dvfs_device_opps_add(), opp->level and opp->rates[0] differ
whenever mult_factor !=3D 1 (it defaults to 1000 when sustained_freq_khz or
sustained_perf_level is 0) or level_indexing_mode is enabled.

Passing an opp->level entry from se->clk_perf_tbl[] into
dev_pm_opp_set_rate() can then silently select the lowest OPP while
protocol drivers program clock dividers for a higher rate, corrupting
I2C, SPI, or UART clocks.

Should geni_se_domain_attach() populate se->clk_perf_tbl[] with
dev_pm_opp_find_freq_ceil() to match dev_pm_opp_set_rate(), or should
geni_se_set_rate() call dev_pm_opp_set_level() when targeting perf_dev?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D2
