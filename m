Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308384;
	b=hgDxGJTfPhs21Cp8xy3vkfv42Tyt96Z5jvD7qtlQ6swVAU9Jvv4vc14h63Lu6ClbQUrr
	 fJwb3Gppvvvksd273cp2FthOstuHd1MgLVa0cMIUTOcX4kkB4f4NNxCr+XenLDQqVBETP
	 VjFfv3YxD2iO+d4Fnpyth4SjqJfTIczZcsG1ogqCIqNo6iF2ntrFbiR0e8a+fZIpKJxDg
	 5T68JgeqCdPuFt/RP43jqVxLo9goK0okpSLGWbItdcNW+jW2rLhxjuIjeu7GbSSek5RYp
	 uncclCwlI/+oBFw9zrCj0eqqvoPQLO0TfqztJWDUI7hQLElCIpQkuXV+ZH19+9SB1Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kjUOsKPQa68KBkCcLrTJkJljnv/JRNEH7gkq+sEtvqI=;
	b=rywdLocKXQASbJzS5POu7pD7qIIgGYvSmJMw/+aettNFTq/i73m2nbyGQ8V8LLvgr72i
	 RrM4hvoAZ7RGs0kD+3KgUWfXd4j4YzXyQfWCuIQKkD4Uu44hV9M6g8eOykQFenq2nEKNQ
	 lK1gy4M1WHMZ41FFCYK1DUtCN5RFGuwct8paOG4u0WNdknWXQCxPDBt3hr4tOe8RdnVOq
	 CsqDlOEU/OhQTNWaTrOxys0lQtOeuq3Zv4pb8YZq/SAfjJQW+ZAcY7AD/K/Gofid7N09l
	 9E00FK4zT1RGoNZizTCPy3mipYiCpmZBvPh5Y1M+dc7NpSg/bVKqpOpl6sGLLSID46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IoLcxZd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81753606A321
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 04:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoLcxZd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4FEB1F01566;
	Tue, 15 Dec 2026 04:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308384;
	bh=kjUOsKPQa68KBkCcLrTJkJljnv/JRNEH7gkq+sEtvqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IoLcxZd/ZiH+3CEEZ0ickBS1zT+SYuLam3PTGSWQiFup/Mhx/ips4IvXKMznN2aiO
	 ov7/XTsiGvwCbeJL7Pmad10u4cDwYzkwXcRcEg5Fku+ilW51DbGKJXsDkF4OR6f8hK
	 tzo6BErm3nm1Qq7WMaiBoqNt4FzGzE6YuxNxVNAgBduyDfEubE4lfRcABRdjEUgpw3
	 PYKEV+Y92jbLxrXMm7e4SwV4PneJ3eSLjEX0DEz1ljke3F/SPxLnu8a2zCrqR2QveP
	 YHbO1SIm6en0JmNCc8X6ieiOR7bsV2ihD7oSF64k1j21qMs/x1RzkbLJwgEgcvluCM
	 WSdOCui141n2A==
Message-ID: <sashiko-outbox-269971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: serial: samsung: Use clk_is_match() in
 set_termios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charlie Jenkins" <charjenkins@tesla.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com>
References: <20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com>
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
Date: Tue, 15 Dec 2026 04:19:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] tty: serial: samsung: skipping setsource() leaves UCON clock
  mux stale
- [Medium] tty: serial: samsung: stale baudclk_rate mismatches UBRDIV
  and DIVSLOT
--

commit 9f1c6e3dea93944d63e899fb8113ab88af9206ed
Author: Charlie Jenkins <charjenkins@tesla.com>

tty: serial: samsung: Use clk_is_match() in set_termios()

This commit replaces the pointer comparison between ourport->baudclk and
clk with clk_is_match() in s3c24xx_serial_set_termios() so that clock
re-enabling and source reprogramming are skipped when the same underlying
clock is selected.

> diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsun=
g_tty.c
> index 782d0175cfe5e..8ab30074b0e66 100644
> --- a/drivers/tty/serial/samsung_tty.c
> +++ b/drivers/tty/serial/samsung_tty.c
> @@ -1494,7 +1494,7 @@ static void s3c24xx_serial_set_termios(struct uart_=
port *port,
> =20
>  	/* check to see if we need  to change clock source */
> =20
> -	if (ourport->baudclk !=3D clk) {
> +	if (!clk_is_match(ourport->baudclk, clk)) {
>  		clk_prepare_enable(clk);
> =20
>  		s3c24xx_serial_setsource(port, clk_sel);

[Severity: High]
Can skipping s3c24xx_serial_setsource() leave the hardware S3C2410_UCON
clock-select bits out of sync with ourport->baudclk?

On S3C6400 and S5PV210, s3c_pm_save_uarts() and s3c_pm_restore_uarts() are
no-ops, so S3C2410_UCON resets to 0 across suspend.  On resume,
s3c24xx_serial_resume() -> s3c24xx_serial_resetport() leaves the mux at 0
and relies on uart_resume_port() -> s3c24xx_serial_set_termios() to fix it.

When a port uses a non-zero mux input, clk_is_match() now skips
s3c24xx_serial_setsource().  The UART stays clocked from source 0 while
UBRDIV and DIVSLOT are programmed for ourport->baudclk, breaking serial
communication.

Since s3c24xx_serial_setsource() already returns early when
info->num_clks =3D=3D 1 or UCON already matches clk_sel, calling it in the
matching else branch as well would keep the mux in sync without redundant
writes.

[Severity: Medium]
Does skipping the !clk_is_match() branch also leave ourport->baudclk_rate
stale when the baud clock frequency changes?

s3c24xx_serial_getclk() uses the live clk_get_rate(clk) to compute quot
for S3C2410_UBRDIV, while the has_divslot path later in
s3c24xx_serial_set_termios() computes S3C2443_DIVSLOT from
ourport->baudclk_rate / baud.

If the baud clock or a shared parent changes rate after probe,
clk_is_match() skips updating ourport->baudclk_rate, leaving UBRDIV and
DIVSLOT computed from mismatched rates and risking framing errors.
Refreshing ourport->baudclk_rate unconditionally would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-samsung_tt=
y_enable-v1-1-f361f7a27ad7@tesla.com?part=3D1
