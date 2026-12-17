Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533284;
	b=Fpr0RXbpJytbYO5QNL6CXgast5daaOT4ij6o7nZfgCCoBKkPZKzDlqn90nv8cC/U9SLp
	 3HwT7d1D9CdAXir/aPXxP3aW3Qkik/QoZibfLqghfBvbHCxYmKFSfLLNHJx0LUNEM6BnW
	 nass3EzdtV12b8FmpRR4JL2dCLiCemwq3r6S15/3UUf3mTHh3AWRepCTSsWmcryWc4sS2
	 ohMfWB0gE5kvOszmOi5GBtOnCS3qXnWLLDxmWg25MX9/EFg7dNWvZRe8XORKVc7ayut9P
	 g5aTurlpBEjbn0vvU9BeFJ8vSOsG1GrQZH75Mz5C+LOpJd0vf51l0Upu/o/1MynmApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=su9Fdp0FQmY86bkcm+bEUnzB9tGsWbf13tpJWjXYKhQ=;
	b=SaNIKVsyOZX9k/+0uwnJlp+/ot587/EmNiBr2OlikrPR3Ya7y6RnlQRenFb1Bih4D5zy
	 qKxOOk3ucsNAtIXE0YG0lOytHMcs39rNIr556HffyzJvQ6NDwh8xKfZA/SXyscXIfeDDW
	 BdbVWE/NXIAZ0x2lV8SPHNGsIDjy9Byp++5Gu8XoP11T3P1B1ZrOia38hHrFNdtRibDMG
	 I6zx4/N46zNB1r+5H/jDNrur1iuH/cCREWfkYZOGDjmQwhX86Rvec6r0qQ4/UDF3imsnz
	 SeI4CifnP6yOC5RtYAYAHeWPMaQjqm9ljNe2MyTGD2wnNcnyVRy2NumjGzSKlc1f2Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="Hf/Zhnam";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lAvVjbOV;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CCC606A331
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CCC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=Hf/Zhnam;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lAvVjbOV
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 838F713807C4
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 13:48:03 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 13:48:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797533276;
	 x=1797536876; bh=su9Fdp0FQmY86bkcm+bEUnzB9tGsWbf13tpJWjXYKhQ=; b=
	Hf/Zhnam8W5I0FZF+DHFHaO+aEFIpbktp/NYdDgMjNbeu5Toqx8CksFPqn6PXFMa
	eRpslRsSTa8R2YvJX+W2tvplHh5QExZEkyscKdcqRB8d3DPjmt1QiLg8ZFHdErqs
	UHkF9LuROIRlz2AoeFW4RHDSQej0yuKasFUQtAG0kdJHcLJGD5ocQ1fMHxPby7Nm
	WjkWc7QjFC0uppA4YjQAONpeABWvZ9C9rj7hJueR0g8m4lluxxj74RflqSzUukp6
	OPaEVzuqZP1dLgeoVMxLgdW5ZekoENnE8jit9BKHJaMoiQD8wEmcwb86H6CxHqIR
	NekK543Ep7FtO8qgWyrTWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797533276; x=
	1797536876; bh=su9Fdp0FQmY86bkcm+bEUnzB9tGsWbf13tpJWjXYKhQ=; b=l
	AvVjbOVbzU37QQdmnwGCGy2FmjTgPCWoK/pZl8VfSFxEdNxVTGNaETbU5UEB94vv
	KPnbpWwZcgcpn5C6beFxZHUJiUfFxWACNcdmvgLKidEO8mTjSh6gb/KDk9GHm9KY
	PX+e901v15lNy/ut9q8lqxWo0eUUGnUVCzhKxS7J6iE0x2AqobLZIfDGpIIicw/N
	11mjy1Bl+t2OwY73q+ttWBEeaR07KByUamsF/Pv/44A0be6poYNiMf7mOn59K8jc
	/OIKoTx6VmNqbik7qvxDbXyXZZVd6zNoZyKEgYBpm/h2Q/j/40MZvi87AQiZbGpz
	8GnHBa/O9FO7tSN1wmOdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797533276; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:K5G5YcEFWa2chbtQP2bmnUDc0SdkkQbJPVfDHYWxZetsz/q
	oXaf7kJ8ImhUj/PVufzgEWnflXteznyrnbUYOdzOsiqaS30Q+82D/y/vDnOIG6fq
	TJ2VR0NAX3KZceBgNz0itsOO3kIefDnt9HTkK9ZsN9m8CqlbyCVLy9TAehbdQQo6
	9CSM5c2Dqt5kLNoqaS5TG46ojmz0p7A5zVO2/0Og/p4gcH/fWasNs7U5dQBrxJPB
	21MHwJASNtUnNlP/gct9ESqG7jhKQziJXaSzQy2E+J3ubYXaq4BJUR1M+HStiqDt
	75H8/+fj5gbiENwdPrMSvpuT/GB4chIlNgJ7k3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0mqPs07IdW1LpT6esHvAPeY8KwHVT/VBzHUjsRa8w2g=:lxHBNzgy8wlHYAfOj7U77pP17oYNgBLKQE3kBbzgIIk=;
X-ME-Sender: <xms:WS4kayCrhl_o5HAt_gOWrbDJFCYHCllP7oBvuAGot1N1qsty8hJFeA>
    <xme:WS4ka3VwJAdkivsTDihO7YsuD7uZ_tA_Ow5rBfvb_DE_ya0j_JUYvh1tbEDeHloxf
    z0qIH90dGZLy9HBHRPFH6Z5ljcUQr-rJCD4Ob_QIiePvKMlLsjQ0mDs>
X-ME-Proxy-Cause: dmFkZTFmIvvwzKM7OWdxKKHsEQxSkus/1MKAKMVoiGWul9nGxX1CqkQj/oBM7OOmyGlydz
    kcApF6gG7XFg6KeF4zJcshXrg03lsDu1T5emlHm5/6EYTGGIIz8Hs7+e+6IwBDeGS/ZjvU
    DeNqfvsz5zkRcCCokjKOK3+fY/wcEN3M6Gb34ioMc4H34KnTvqLvVYRFfIUnPBwwzOc2OS
    42y5O3VmV/7PCHFM9iTYp0NWpMVfEcxTNCIsGjR8CswVJhLRuz4tXO4S8WH0qSJJ6RLpiT
    z0MeChre7OVohDjxKLKPeFl5SV7mpmhmgSwe9muFqMaLS/gAQqGPDnsyxBD6IfswIisYnF
    pQJsRLdmKaubj5CffctzlDqj6CVI5sai7Jz3dNRxWj5tKw1/97ShLZiEsUQ3uMQO3gKJs4
    xPqk6vW/mCMxKCEsFuP4r67glYxaQmftbJTdi5vDtDaSE2liCEI75+pvManqh4UY12lNYV
    fuDpMfJiLHBD7Cfh9Sort+hWhJA7YCO8dmZ9ekveWVLyaQLI7FsxjDWJVCFGSpltqMxTfJ
    kxB1XE+zLhbj2NNVhPI2iZaOSBp5/tIO7lRTpF046b+YWZlUgmXYn21S62rH1Ph3sNzEG4
    75TRVeRY8c7A5dmPY19kKS0/DDLy5Ygohd3chzvCyYqv6ZmaSA/2ggx+5c7A
X-ME-Proxy: <xmx:Wy4kayI4xdJlbxJOykRx9MoYJzer0TUcNnu498p1PvH6OA6W3CKUVA>
    <xmx:Wy4ka6QDe2z7jSHMF0J4ssrDzVSt_DFV5bb8qcsLL2Nzpby46CT4SA>
    <xmx:Wy4ka6L5CtDlnsGR_lTnQ2PtGPbXVv9wj8Wy1eLdSNncKzHB8RwemA>
    <xmx:Wy4ka991ErvkivfoCvp-i9vOu7BTnI6dV75CzpUZgM_o7k8We8BJoA>
    <xmx:XC4kaxHjhX5EPK2ZImbVmmJ8KfE6qQxtB3tR-whUDyKZL6j_db5OD0ED>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 723E5F8009E; Thu, 17 Dec 2026 13:47:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AL2s5nwxafrw
Date: Thu, 17 Dec 2026 19:47:30 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Message-Id: <41e8ccb5-fd10-4c9c-8ff6-c501218f88bb@app.fastmail.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-2-7d98125dce02@bp.renesas.com>
Subject: Re: [PATCH 2/2] serial: sh-sci: Add support for RZ/T2N RSCI
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

Thanks for your patch!

On Sat, Dec 5, 2026, at 17:56, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> The RSCI IP on the RZ/T2N (R9A07G076) SoC is similar to that on the
> RZ/T2H (R9A09G077) SoC, but its serial clock is connected to a CPG mux
> that selects between the PLL1/PLL4 dividers and an external clock input.
> The driver can determine from the clock frequency it obtains whether the
> external clock is in use, so no extra DT property is needed to describe
> that.

Currently the driver doesn't handle the muxing on RZ/T2H yet, right?
I believe this can be implemented using clk_round_rate() for both RZ/T2N
and RZ/T2H, so there is no need for special handling in the driver.

> Because of this difference, a separate compatible is required. Add the
> OF match entry and earlycon declaration for RZ/T2N, reusing the RZ/T2H
> RSCI data.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

> --- a/drivers/tty/serial/rsci.c
> +++ b/drivers/tty/serial/rsci.c
> @@ -727,6 +727,7 @@ static int __init 
> rsci_rzt2h_early_console_setup(struct earlycon_device *device,
>  	return scix_early_console_setup(device, &of_rsci_rzt2h_data);
>  }
> 
> +OF_EARLYCON_DECLARE(rsci, "renesas,r9a07g076-rsci", 
> rsci_rzt2h_early_console_setup);
>  OF_EARLYCON_DECLARE(rsci, "renesas,r9a08g046-rsci", 
> rsci_rzg3l_early_console_setup);
>  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g047-rsci", 
> rsci_rzg3e_early_console_setup);
>  OF_EARLYCON_DECLARE(rsci, "renesas,r9a09g077-rsci", 
> rsci_rzt2h_early_console_setup);
> diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
> index 73639b974c27..3056955ade59 100644
> --- a/drivers/tty/serial/sh-sci.c
> +++ b/drivers/tty/serial/sh-sci.c
> @@ -3692,6 +3692,10 @@ static const struct of_device_id of_sci_match[] 
> __maybe_unused = {
>  		.data = &of_sci_scif_rzv2h,
>  	},
>  #ifdef CONFIG_SERIAL_RSCI
> +	{
> +		.compatible = "renesas,r9a07g076-rsci",
> +		.data = &of_rsci_rzt2h_data,
> +	},
>  	{
>  		.compatible = "renesas,r9a08g046-rsci",
>  		.data = &of_rsci_rzg3l_data,

As per my comments on the DT bindings, I think none of this is needed.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
