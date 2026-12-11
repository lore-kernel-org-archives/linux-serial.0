Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014785;
	b=J2B/7ZBHCMoYJIH8rqN4jhdN5UvKsdiZbgt4ttvtolks3+g63c6+Io/jVNY6Cg0b56vI
	 YOQ1L0TsUE8R5U+AN0N+P3b2pJtg798aACcg5mX5Er/U2ta/YmnoTyeWYirATPpzdHgTU
	 qBIEKmt5ga7Jm8dhnfmbW9S21OdDTnNYsEYc/kQE+f5YXQUYr5SbWIgt1cs9LPOUJRk4a
	 0oBRtEo5tGyOidGBrSmAG1nfifHxyPtQY/zxoZxKcke0/80H76ZHEnPwJMnonl78a6TjY
	 D23246m/MR3V5vg1bE8aDW9pyOxN6PeJ2tq+a7vMOrNEknbeh2vOnPaFRr6RCyNHEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9GwmPnIbd6cnP9hOKB2ZHObJaLdZQZOtHhhasJbVHY=;
	b=JyWo63x8K3SQu0ehs5FJo/O4HPC2e784goovBSKtpBadUG2t1AteVbUap8A1z1H8pOSS
	 WO8ljj9PnlEhtc8aKiLnIURYqgv/HmMQTrwuWglrqSEe2yM2/7JRQYa3vV8FNiPGUnRqX
	 lUad7n1kci0Vio8ffNEV3lZ7vr31EksBxM7k8ngtOxXtRLCNtxe4+0Lfa/3QPAwTk8NAi
	 KzNoGKT8n5S6LiTA/+Gya/qVfgSTAxx1M+W1udR6w5myeLrN+Zp+nIkVDUc0AAgkidZUJ
	 j9yJKV3MQJQOHCFCcmKNDRV8AQ4Xipz69qqbt33tpWq5+jAJd/TDuRI5HpJ3Km4jtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv5xVhEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723BB606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv5xVhEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03B21F01563;
	Fri, 11 Dec 2026 18:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014785;
	bh=j9GwmPnIbd6cnP9hOKB2ZHObJaLdZQZOtHhhasJbVHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mv5xVhEukUgFX1KemfkxccDw8O4Y7AvIze4/fVsX18+yNSvOT9ooycFUs9Eajx8Ap
	 bxsmWCKOY9Uj8Pv6XZgYzfHysVLyKxLEZQWSXimfmI3XoIpYv2MUbDe4K/YkY+YADw
	 wIpMmuXyu7mDeFmHh/yVclZoa4SjuC3GHgjZNNSzXaQoXB9hSJAnjI2gBS+17EIqut
	 ukItjxxdGKqtvjz3yo0oGiVmcjPmBo4AkBBylDoCQyiw0c/MluLvgLiliQySL2LQmd
	 kJsBTKHbilpLZogZAlt3jiBCXc3iqXQx0Em4B3mCQQw8lbpt1qVNOJ8boVnwAeo/67
	 Ua4ySAsRw/pPw==
Message-ID: <sashiko-outbox-264315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 18:46:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] soc: qcom: geni-se: stale kernel-doc on
  geni_se_resources_activate()
- [Low] soc: qcom: geni-se: false geni_se_clks_off() rationale and stale
  kernel-doc
--

commit 748d74ee347961e77df9d719544b232ca93585d8
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

soc: qcom: geni-se: Remove OPP rate reset from resource deactivation

This commit removes the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate() and updates its kernel-doc comment.

> Additionally, clocks are already disabled by geni_se_clks_off(), making
> the OPP rate reset unnecessary during resource deactivation.

[Severity: Low]
Is this rationale about geni_se_clks_off() accurate?

dev_pm_opp_set_rate(dev, 0) skips clock programming and calls
_disable_opp_table(), which drops OPP bandwidth votes, disables OPP
regulators, clears performance levels and required-opps genpd states,
and clears opp_table->enabled.  geni_se_clks_off() only disables clocks.

Later patches in this series, such as commit "serial: qcom-geni: Use
geni_se_set_rate() for source clock configuration", also restore
geni_se_set_rate(..., 0) in the consumer drivers' runtime_suspend()
callbacks.

Removing this call also leaves the kernel-doc comment on
geni_se_resources_activate() contradicting geni_se_resources_deactivate().

> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni=
-se.c
> index b9f6183b68fcd..31b525ea8f7b4 100644
> --- a/drivers/soc/qcom/qcom-geni-se.c
> +++ b/drivers/soc/qcom/qcom-geni-se.c
> @@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
>   * geni_se_resources_deactivate() - Deactivate GENI SE device resources
>   * @se: Pointer to the geni_se structure
>   *
> - * Deactivates device resources for power saving: OPP rate to 0, pin con=
trol
> - * to sleep state, turns off clocks, and disables interconnect. Skips AC=
PI devices.
> + * Deactivates device resources for power saving: pin control to sleep
> + * state, turns off clocks, and disables interconnect. Skips ACPI device=
s.
>   *
>   * Return: 0 on success, negative error code on failure
>   */
> @@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
>  	if (has_acpi_companion(se->dev))
>  		return 0;
> =20
> -	if (se->has_opp)
> -		dev_pm_opp_set_rate(se->dev, 0);
> -

[Severity: Low]
Should the kernel-doc comment on geni_se_resources_activate() also be
updated?

Immediately below geni_se_resources_deactivate(), it still states:

drivers/soc/qcom/qcom-geni-se.c:geni_se_resources_activate():
 * Unlike geni_se_resources_deactivate(), this function doesn't alter the
 * connected genpds' performance states, which must be additionally handled.

Neither helper alters connected genpd performance states now, so this
comment contradicts the implementation and misleads protocol driver
authors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D3
