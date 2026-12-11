Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012497;
	b=TcTuA1IR5bJJOs0+lNYBVNRVqrM4M6Bf8sRK1qv4E+rTg8GOLxjp4O8n1j7Av/cyIBCA
	 KoRm2DHLtd5f4RP/4NpGxFcZz7lvTJyQtneGvRvOqVoX7N0CpqljlEMaMyBQBkgRt+Vwt
	 UIQAVUugT1do6xgBetVzGdP5JxQO3alKQ+9KGLpyiSvampsrNJOLzxDmDgpXdiCzx1/2z
	 JugsP3A4Wn3if/EuTus4NjHmsza3wIa9wX6dMnh6gsdhFaaIcBBKfPeIF8oKEzwnneNPC
	 IxCnJf1bQFKFTjie18M22rkBu+iwGvo8Yjrw1wJS50fvwxOapCpiPwqsZFEdVSGL3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D135Nx/T6Z9Dy8kdruFg86m6EhSNFE3wxH1Jn5PEnZU=;
	b=5LW0wdXkfNRTGuzoeHHO6kPQBECxUaw/AVOdErcYRcp1lzXdh/fpfDg7dCAVosjNRMLt
	 R7cja/42x85DqIXCG+IU49PygK9kfI90jjkmaTP0JnKetb9PrEwam6s4p/kcXpafVH0uK
	 9E2HDsul76lSqLwGmA0cRi+/3TckOULZ/6qkaJw/P5gfZnvkhKvggNRrPgHKJU9YVRX+g
	 6TxbzTUgr36WbSsq1mrUUE3Fnr7EqushTxfpZCjNwVF4j8q1azLCJb/aFAIdaOIb07OVQ
	 UtebtMLB6smLRwTZmSMS9g19iEB31RTDV14l4PgOzB4TTpxRV0s8FwI0Va+/7tF6TbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+fYdZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F089606A31D
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4+fYdZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131B51F01562;
	Fri, 11 Dec 2026 18:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012497;
	bh=D135Nx/T6Z9Dy8kdruFg86m6EhSNFE3wxH1Jn5PEnZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4+fYdZYu2V9VrgkeMRwRtP4Chz1NOqQqBkrGjCUuTTkvwPkB8PMFsLF7iNeM7Gu6
	 nk2CSebDT55XMLrYmFlKcwyZYE0bSUJcClH89tqZqyLR2xFBgwgw/1SoK31wzOsnDp
	 hDpPusdbIALMKmu7lFHNWh1rb6XssNTErsgxXGmG5iZN7JlGpYH95GT4RG5Xw6NtSi
	 QIu1Qc3WWmIJyjjotVOagj/aA+gIrfTEOKfM8tmV1F34cRACOxTDesuLe9LsgVxr+p
	 UrJFQofizBj9X5z+2hoWliyenaBL8ap5hj+mApMk37FRLQbjBr6hADJAvxyFyIFE8u
	 4GVVvQZq74flQ==
Message-ID: <sashiko-outbox-264218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/8] soc: qcom: geni-se: Populate clk_perf_tbl with
 SE source clock frequencies from perf OPP table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 18:08:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] soc: qcom: geni-se: populate clk_perf_tbl with OPP levels
  instead of Hz
- [High] soc: qcom: geni-se: geni_se_domain_attach() breaks SA8255P perf
  OPP ABI
- [Medium] soc: qcom: geni-se: allow zero OPP entry causing
  divide-by-zero
--

commit ef48c8ceaa5928c5039469b1d9c2e421c94bfb7e
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies =
from perf OPP table

This commit updates geni_se_domain_attach() to iterate over the perf power
domain's OPP table and populate se->clk_perf_tbl and se->num_clk_levels, so
protocol drivers on SCMI-managed platforms can use geni_se_clk_freq_match()
to select a source clock frequency and divider.

> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni=
-se.c
> index 6a7bb9807f50b..06d4e8e56ecbc 100644
> --- a/drivers/soc/qcom/qcom-geni-se.c
> +++ b/drivers/soc/qcom/qcom-geni-se.c

[ ... ]

> @@ -1192,6 +1198,32 @@ int geni_se_domain_attach(struct geni_se *se)
>  	else if (ret < 0)
>  		return ret;
> =20
> +	perf_dev =3D se->pd_list->pd_devs[DOMAIN_IDX_PERF];
> +
> +	num_opps =3D dev_pm_opp_get_opp_count(perf_dev);
> +	if (num_opps < 0)
> +		return num_opps;
> +	if (num_opps =3D=3D 0)
> +		return -ENODEV;
> +
> +	se->clk_perf_tbl =3D devm_kcalloc(se->dev, num_opps,
> +					sizeof(*se->clk_perf_tbl),
> +					GFP_KERNEL);
> +	if (!se->clk_perf_tbl)
> +		return -ENOMEM;
> +
> +	level =3D 0;

[Severity: Medium]
Can starting the search at level 0 allow a zero-valued OPP into
se->clk_perf_tbl[0]?

Both SCMI perf (process_response_opp()) and the OPP core accept a 0-valued
OPP, whereas geni_se_clk_tbl_get() starts at 1 Hz and stops on freq <=3D 0.
When geni_se_clk_freq_match() later runs on a table containing 0 with
req_freq > 0, divider =3D DIV_ROUND_UP(0, req_freq) evaluates to 0 and
tbl[i] / divider divides by zero.

Starting the search at 1, tracking the actual count of positive entries
stored in se->num_clk_levels, and stopping cleanly on -ERANGE (returning
-ENODEV if none are found) avoids this.

> +	for (i =3D 0; i < num_opps; i++) {
> +		opp =3D dev_pm_opp_find_level_ceil(perf_dev, &level);
> +		if (IS_ERR(opp))
> +			return PTR_ERR(opp);
> +
> +		se->clk_perf_tbl[i] =3D level;
> +		dev_pm_opp_put(opp);
> +		level++;
> +	}

[Severity: High]
Should this loop populate se->clk_perf_tbl with OPP frequencies in Hz via
dev_pm_opp_find_freq_ceil() rather than OPP levels via
dev_pm_opp_find_level_ceil()?

scmi_dvfs_device_opps_add() sets data.level to dom->opp[idx].perf and
data.freq to perf * mult_factor (or indicative_freq * mult_factor in
level_indexing_mode), where mult_factor defaults to 1000 and is not
guaranteed to be 1.

Both geni_se_clk_freq_match() and dev_pm_opp_set_rate() operate on
opp->rates[0] in Hz.  Whenever mult_factor !=3D 1 or level_indexing_mode is
enabled, storing opp->level breaks divider calculations and causes
dev_pm_opp_set_rate() to pick the wrong OPP or clamp to the lowest one.

Also, opp_table->opp_list is sorted primarily by opp->rates[0], so linear
ceil scanning by level can fail probe with -ERANGE on duplicate or
non-monotonic levels, or -ENODEV if opp->level is unset.  Using
dev_pm_opp_find_freq_ceil() with an unsigned long freq avoids both issues.

> +	se->num_clk_levels =3D num_opps;

[Severity: High]
Does unconditionally populating se->clk_perf_tbl here break backwards
compatibility with deployed SA8255P and SA8797P SCMI firmware?

Existing SA8255P firmware exposes protocol rates directly as perf OPPs, as
established by commits abffd1e6c4f1 ("serial: qcom-geni: Enable Serial on
SA8255p Qualcomm platforms"), 10e74f4c5046 ("i2c: qcom-geni: Enable I2C on
SA8255p Qualcomm platforms"), and b3e1d0948ca9 ("spi: qcom-geni: Enable SPI
on SA8255p Qualcomm platforms").

Reinterpreting those OPPs as SE source clock frequencies for existing
qcom,sa8255p-geni-* compatibles without a new compatible, DT property, or
firmware capability check breaks boards running existing firmware.

With the follow-up patches in this series, geni_i2c_probe() ->
geni_i2c_clk_map_idx() requires an exact 19.2 MHz match in se->clk_perf_tbl
and fails probe with -EINVAL when firmware exposes I2C bus frequencies,
while UART and SPI select wrong perf levels and overwrite divider registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D1
