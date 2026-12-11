Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016002;
	b=Uvf/nDT5FT40kKPEnZScbneGdC7xzctyupLUG/1uXzDY/Zpf9f67UNZvdxIAI1HVVu4O
	 9BURrUOw6zJLyY+7mK+RjKyILIm/Ijmogdlewoh+G61LTMd74BEpOxXSnQ68fiqheCu5v
	 IzmYVDUJyVReJ8VykXR9R6YWsmdWPxt5rQAjqFr5Udg3z2uFE8yFydJKHk+0xA0BE+3Ib
	 VGCOdJORV7w0TGPEmg5EyRztsauUMN1LaxMe91sxGeBVcO9wUiX1GULdhCGjvMXIaKuYa
	 A/Z9Mw1y9S5bdY4xgtvEwQES3cGL9yYsPlo5Xv5bibaiT3uDXIL8qUNNXXaHHxqnDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/XRPd90zoA1be9CvKAwi4om4BSUCy5s9DX8vPxnPn+g=;
	b=Gh2RcEVb54v4ASHN5AjGQ2aYGGdodVTGWSzLBHowb0ApBKyAZHLjOURAtYrA/wC1ybfs
	 W62zT3cD7u2OxaRukKW6VoIS0ExjRZQV7P/PGtL3x7uJ83Fx3VHA1XHZzmXpKv6znWh4X
	 HFi/gyyDjH/bEvQxdpEe6qFJ1XQ/RXkZ+jse6jG+eo8eHmtsMGeWPolN2cuNWiZLzpfVH
	 lOrB49TGtlVfEy5wlhKqlHdRmZHr+Him0VYXZ3sYYr7od3Hv/UqklrQJF1i6dn8Mde2jz
	 givFNe5sjSh6SBGEwto+nifEpLaJK+0rYVjSWsLpIdtu7bZDkM78J0z/y2lLOvtBgjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCZPpr4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA825606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 19:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCZPpr4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74CA41F01562;
	Fri, 11 Dec 2026 19:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016002;
	bh=/XRPd90zoA1be9CvKAwi4om4BSUCy5s9DX8vPxnPn+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCZPpr4PPs95UlelnsboL9meE1ST1DRhdhUP6kCOURyBueqYcF6EOXg/2g1nrO3VZ
	 Rdr7ou7eEr76jaqL2YsVnz6S8fv2CaOYJeDaVTh5Yq4ycL5b6XXv6yMI4TIVGFoPmJ
	 /czqIfE85Bfhe2Oz6+D7SPuGp5Yu78mdI2BL4DyvN3q9SUEKjhWFmXwSMYu3iCXtr8
	 IVy/cXdzoOrKXvJRkSC0NWdP2vhh7JRgyB91Dlyrg4hNm7MVflhrKsj/zv0r1NvbuW
	 A0SttlAYWc45+nJFH5gGU4gyMHuj9C/lQztdkHyHpfLb3k/mloiAye63TCFj1S30Td
	 /AVuh/2A/57Cw==
Message-ID: <sashiko-outbox-264367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/8] serial: qcom-geni: Use geni_se_set_rate() for
 source clock configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
 <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 19:06:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] serial: qcom-geni: breaks SA8255P/SA8797P baud-rate SCMI
  firmware ABI
- [High] serial: qcom-geni: OPP level/freq mismatch and div-by-zero on
  SA8255P
- [Medium] serial: qcom-geni: caches clock rate before
  geni_se_set_rate() succeeds
- [Medium] serial: qcom-geni: missing power_off() rollback in
  runtime_suspend()
--

commit a8fc6220f719e14c21f95c49f09e03bec2ebc87f
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

serial: qcom-geni: Use geni_se_set_rate() for source clock configuration

This commit drops the per-device set_rate callback so
qcom_geni_serial_set_termios() always calls geni_serial_set_rate(), and
switches source clock updates and runtime PM suspend/resume to
geni_se_set_rate().

> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/q=
com_geni_serial.c
> index 123d1395c7ce3..88b64db0ce063 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c

[ ... ]

> @@ -1461,7 +1460,10 @@ static int geni_serial_set_rate(struct geni_se *se=
, unsigned long baud)
> =20
>  	uport->uartclk =3D clk_rate;
>  	port->clk_rate =3D clk_rate;
> -	dev_pm_opp_set_rate(uport->dev, clk_rate);
> +	ret =3D geni_se_set_rate(&port->se, clk_rate);
> +	if (ret)
> +		return ret;
> +
>  	ser_clk_cfg =3D SER_CLK_EN;
>  	ser_clk_cfg |=3D clk_div << CLK_DIV_SHFT;

[Severity: High]
Does passing clk_rate from geni_se_clk_freq_match() into
geni_se_set_rate() mix OPP performance levels with OPP frequencies on
SA8255P?

In commit "soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock
frequencies from perf OPP table", geni_se_domain_attach() fills
se->clk_perf_tbl[] with opp->level via dev_pm_opp_find_level_ceil()
starting at 0.  geni_se_set_rate() calls dev_pm_opp_set_rate(), which
looks up opp->rates[0] instead.

On SCMI perf domains, scmi_dvfs_device_opps_add() sets data.freq to
perf * mult_factor (default 1000) or indicative_freq * mult_factor, so
opp->rates[0] and opp->level differ.  Looking up an opp->level in that
frequency table picks the wrong source clock OPP while programming
mismatched dividers, corrupting UART baud rates.

Also, starting at level 0 stores 0 in se->clk_perf_tbl[0] if an OPP has
level 0, making divider =3D DIV_ROUND_UP(0, req_freq) zero and causing a
divide-by-zero in geni_se_clk_freq_match().  Populating se->clk_perf_tbl[]
via dev_pm_opp_find_freq_ceil() starting from 1 avoids both problems.

[Severity: Medium]
Should uport->uartclk and port->clk_rate be updated only after
geni_se_set_rate() succeeds?

If geni_se_set_rate() fails, this returns early before programming the
hardware dividers, leaving port->clk_rate holding the rejected rate.
The next qcom_geni_serial_runtime_resume() then replays that stale
port->clk_rate, either failing resume or pairing it with old dividers.

> @@ -1499,7 +1501,7 @@ static void qcom_geni_serial_set_termios(struct uar=
t_port *uport,
>  	/* baud rate */
>  	baud =3D uart_get_baud_rate(uport, termios, old, 300, 8000000);
> =20
> -	ret =3D port->dev_data->set_rate(&port->se, baud);
> +	ret =3D geni_serial_set_rate(&port->se, baud);
>  	if (ret)
>  		return;

[Severity: High]
Does calling geni_serial_set_rate() unconditionally break the existing
SCMI firmware ABI for qcom,sa8255p-geni-uart and
qcom,sa8255p-geni-debug-uart?

Commit abffd1e6c4f1 ("serial: qcom-geni: Enable Serial on SA8255p
Qualcomm platforms") established that those compatibles (and the
qcom,sa8797p-geni-* fallbacks) pass UART baud rates directly as SCMI
perf levels while firmware configures the SE clock and divider.

With existing firmware on those platforms, geni_serial_set_rate() matches
baud * sampling_rate against the baud-rate table, picks the wrong OPP,
and overwrites GENI_SER_M_CLK_CFG, GENI_SER_S_CLK_CFG, and
SE_GENI_CLK_SEL, breaking UART communication and console output.

[ ... ]

> @@ -2059,15 +2061,19 @@ static void qcom_geni_serial_remove(struct platfo=
rm_device *pdev)
>  static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device=
 *dev)
>  {
>  	struct qcom_geni_serial_port *port =3D dev_get_drvdata(dev);
> +	int ret;
> =20
> -	return port->dev_data->power_off ?
> -	       port->dev_data->power_off(&port->se) : 0;
> +	ret =3D port->dev_data->power_off ?
> +	      port->dev_data->power_off(&port->se) : 0;
> +	if (ret)
> +		return ret;
> +
> +	return geni_se_set_rate(&port->se, 0);
>  }

[Severity: Medium]
If geni_se_set_rate(&port->se, 0) fails, does this need to roll back
power_off() via power_on()?

geni_se_resources_deactivate() has already disabled clocks, pinctrl, and
interconnects.  On error, rpm_suspend() resets the device to RPM_ACTIVE,
so later UART MMIO hits unclocked hardware and a retry of runtime_suspend
disables clocks and interconnects a second time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-derive_clk=
_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com?par=
t=3D4
