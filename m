Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019447;
	b=CEPtN+Llv7bxBbBT0LWGwwyVkfW0mrKRPjI0IgNnwDGxV5WnUTEGgAGQIOTAkoKkIh5R
	 LIz9nLKRvzmy763METcb3BPmvVDWJfteNtDDJTdV8NYWBd5xJSFK5TX0z4r4DpAxAT0DL
	 S4DXGjBkiiWJCFwa5yUrxFZNv/a5eUTSTGrItvKOc855sax5Za/USF8X/JOATQMng0G50
	 ylN4sF4wBLtx34uqW5gjoKc1VRWHQ/jvVCluj5RQcQnuSdbANabNXIHuSAE7p0887O2YT
	 Qc1A89lyhHH64D4TeyjJfiSON7LQmznK5HKKwULfrF1NgOfvpLCKrYhuXXR+y14jvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xynBhYa4JbbJWzYL+g86j+B0XHpZ4E1L1bK9MAAiiYM=;
	b=SGP9oqRKJDRMSXsqzDUdmPY4kINapqqFqnf9qTG0KCe+X5u6KRiYB/gj2OKmjS0dU+wE
	 6bdcvcjMoTQm+h5v81yhJdSXarFMbDzG1XSmuRhdZyv4ZyLbP8+l7h8x/6Zqx68fRKMYf
	 TSzW8tdegDeXzTvOV4zXt3K66Y3ZYulAJtZXw25DMADrHVHSfb018xZZF6fv8+cjSI2hQ
	 0f6HddYkbe1tTi9ltCPS82CeTkBRT3j3oPs9nJE/HXS8ctEjsPSKgfBq9H7gbvW7RB2Au
	 BcvyeOsVElSffdFRZgW/X9Hr++Igy3lyTRGoxts98gn/QuvMVDY1RXCtv2+x+VxD0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drFXrsdi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11113606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 20:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drFXrsdi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8A31F01562;
	Fri, 11 Dec 2026 20:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019446;
	bh=xynBhYa4JbbJWzYL+g86j+B0XHpZ4E1L1bK9MAAiiYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drFXrsdi/xH2x7oaXzRLbmQmPEI2oQD7nwVrAumdygPXXtiYJh1d/tJqL/Q2O/pSD
	 4ZbJYdFn36LmyrIlBzKKpI6AJQe/1GqNVisCup77WiMKqWEvUuxqPlq3ET5NdZZhnw
	 jSz8t3/tZSKG6IXT7ghtJLSC0hqcOVVupP0RBtYRqKbu/uBMcPBe7sPD14cchBSd0r
	 O10omfqOZmAzR+uz4Ot3s9GR2UhEdbW3ovips5GgtmKEbGJEKWkf+nuP2ByIEJeQVA
	 AtKy1JJf9hV8hHbwcEh0wP++u2C4axEomkRcgG+bUogKyqvF3YmWZMP4xRfiK+O+xZ
	 x7+Llp8nbskwA==
Message-ID: <sashiko-outbox-264497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] i2c: qcom-geni: Use common GENI resource
 initialization helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-7-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-7-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 20:04:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] i2c: qcom-geni: re-vote ICC bandwidth per transfer in
  qcom_geni_i2c_conf()
- [Medium] i2c: qcom-geni: leak GPI DMA channels on
  geni_i2c_clk_map_idx() failure
- [Medium] i2c: qcom-geni: leak GPI DMA channels when
  geni_i2c_clk_map_idx() fails
- [Low] i2c: qcom-geni: duplicate dev_err_probe() and %d format for u32
  clk_freq_out
--

commit 77c2a4931d9048473bb4ccd4747cf4f547e664a0
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

i2c: qcom-geni: Use common GENI resource initialization helper

This commit removes the custom geni_i2c_resources_init() wrapper so the
driver can use geni_se_resources_init() directly, moving clock frequency
validation into geni_i2c_probe() and ICC bandwidth voting into
qcom_geni_i2c_conf().

> diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-=
qcom-geni.c
> index e678507438eff..63a97fac757c9 100644
> --- a/drivers/i2c/busses/i2c-qcom-geni.c
> +++ b/drivers/i2c/busses/i2c-qcom-geni.c
> @@ -275,7 +275,9 @@ static int qcom_geni_i2c_conf(struct geni_se *se, uns=
igned long freq)
>  	trace_geni_i2c_bus_setup(gi2c->se.dev, gi2c->clk_freq_out,
>  				 itr->clk_div, itr->t_high_cnt,
>  				 itr->t_low_cnt, itr->t_cycle_cnt);
> -	return 0;
> +
> +	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
> +				  Bps_to_icc(gi2c->clk_freq_out));
>  }

[Severity: High]
Does moving geni_icc_set_bw_ab() into qcom_geni_i2c_conf() introduce a
per-transfer interconnect and RPMh regression?

gi2c->clk_freq_out is fixed at probe time, while geni_i2c_xfer() calls
qcom_geni_i2c_conf() unconditionally on every I2C transfer.

icc_set_bw() has no early return when the requested bandwidth is unchanged,
so each transfer acquires the global icc_bw_lock, re-aggregates all three
ICC paths, and runs qcom_icc_bcm_voter_commit(), which invalidates RPMh
caches and submits synchronous rpmh_write_batch() mailbox transactions.

Keeping the one-time geni_icc_set_bw_ab() call in geni_i2c_probe() avoids
this overhead while still allowing geni_i2c_resources_init() to be
removed.

[ ... ]

> @@ -1255,6 +1241,11 @@ static int geni_i2c_probe(struct platform_device *=
pdev)
>  	if (ret < 0)
>  		return ret;
> =20
> +	ret =3D geni_i2c_clk_map_idx(gi2c);
> +	if (ret)
> +		return dev_err_probe(gi2c->se.dev, ret, "Invalid clk frequency %d Hz\n=
",
> +				     gi2c->clk_freq_out);
> +
>  	ret =3D i2c_add_adapter(&gi2c->adap);
>  	if (ret) {
>  		release_gpi_dma(gi2c);

[Severity: Medium]
Does this error path leak the GPI DMA channels requested in
geni_i2c_init()?

When FIFO_IF_DISABLE is set, geni_i2c_init() calls setup_gpi_dma(), which
requests gi2c->tx_c and gi2c->rx_c with non-devm dma_request_chan(). If
geni_i2c_clk_map_idx() then fails on an unsupported clock-frequency, probe
returns without release_gpi_dma(gi2c) and permanently leaks both channels.

Moving geni_i2c_clk_map_idx(gi2c) before geni_i2c_init(gi2c), or calling
release_gpi_dma(gi2c) on failure, would avoid the leak.

[Severity: Low]
Should this just return ret instead of wrapping geni_i2c_clk_map_idx() in
dev_err_probe()?

Every error path inside geni_i2c_clk_map_idx() already logs the specific
failure reason, which is why commit cb97bf3d4f91 ("i2c: qcom-geni: Fix
hardcoded clock index in SE_GENI_CLK_SEL") removed this wrapper.

Adding it back duplicates and misreports source clock failures as an
invalid output frequency, and formats unsigned u32 clk_freq_out with %d
instead of %u.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D7
