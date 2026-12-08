Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713117;
	b=fTVpjv0HlQhjiXpLI5v5e8Bk0vPCSIwLWZdIJcNJh6/XwKsli3R2IRlnqp/GBwMS5+KC
	 Wv9MykkPRgrGpwbTCxLGkq9+4zwUdzgCjsvuxV7x7MJZqgh8TyuA0xZjfmVE5lZphwvJ2
	 iogClAr5x51Z43N4gS5oG7pWc/Kq4uuY/ngauqJiiXQ2XDFSUs6nNwpYE+l17kar6vv+l
	 WkdBbJaw7ZdZZeizCNvTRtATN+KaBkS/MC2kW61wm3ETg9MpRWJI3hIWoZJZhqfkyrC+i
	 /mk97ECGuH9ZdmAtaxOYpwo5KAJdr/dvVF5haqA4f3lKOn7uinrwHICLx6U+UFo6pOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bfOhuHiDYxrGzwq3GJ9cllvLsBG/Xz+SKvJwL4EGryU=;
	b=4qxctJMsy3idrgOikIwPXdkDM3f+bSJcYQubwtDAEw6FQx5rZ2hn6ETN9D3V3+2f/dyX
	 mHqdDRcCZ6nCVh7Wyd637RSJygUBBQR1r/J8OrUAAwbkR+ZowGVyRTyPykFoPsDceiu/V
	 /BcNRb9iNBp1ShcBvQDTCE0eR9bFh4yIPxwMwEObnz4fDc99abUNCtJ9r83jVzbeq7/OE
	 7Dzl2d3O9HUWooJvBUOMj9zF1KBVp8pQv4QX7qBD4os4T0xAYDmbHRwsVg5Th7/s8LDiC
	 pOGDoW+N3U7MliQDX/+NSCxtTyFt25DajozskBVh1OGYf3lrhdkXcmYNDQwV1CW7dLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvaQsRl2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32AB606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvaQsRl2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B40F1F0092B;
	Tue,  8 Dec 2026 06:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713117;
	bh=bfOhuHiDYxrGzwq3GJ9cllvLsBG/Xz+SKvJwL4EGryU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HvaQsRl2TxgDauXOoDZMd7A3Tt25IyAHjmSQgvMFU8BvZ4Y4by24OUcUXPBuII7DV
	 DEAeKwkC1+qmN5dCVOla2kwBfE0BzO2TpK/X/SUUdf5YDANNsivF3eWee7G4vq1kRT
	 aaB8XD2PPcXjjCnkTB66EoUIOi4ufIVWOGD9TyAkb+G6Td0VQLwKG7VD1bjPKHirv4
	 a0FYljcsmM13iOVeiPQlI8uSvO0ihpr80lOLnBmj1EyX4E0KUMvqPesUup1slwD9ay
	 nj7yyi+qRBq9ip3qpDt20vxQs9l1saFl4G+hbr2zjPoJQ2Og59BWUqNGvxdXqXtKeN
	 GB0WeUosHoUyQ==
Message-ID: <sashiko-outbox-255899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] serial: 8250_pci: don't re-enable an enabled
 device on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>
References: <20261208-c3-n108-v1-1-a3f3a7d95f5d@illinois.edu>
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
Date: Tue, 08 Dec 2026 06:58:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] serial: 8250_pci: dead pci_enable_device() branch in
  pciserial_resume_one()
- [Low] serial: 8250_pci: missing Fixes trailer for enable_cnt leak fix
--

commit e4a07ccec49a31b1115c41bae3ad069683a2f400
Author: Weidong Wang <weidongw@illinois.edu>

> serial: 8250_pci: don't re-enable an enabled device on resume
>
> pciserial_resume_one() calls pci_enable_device() on every resume. Probe
> already enabled the device with pcim_enable_device() and suspend does
> not disable it, so each suspend/resume cycle adds one to enable_cnt
> that nothing drops. After N cycles, unbinding the driver leaves
> enable_cnt at N and the device enabled.
>
> Only re-enable the device when it is actually disabled.
>
> Found by an AI code review agent (an LLM-based bug-finding tool
> developed by Zijie Zhao and the submitter) and confirmed on an
> unmodified kernel, without error injection, on x86_64 under QEMU with
> the "pci-serial" device (1b36:0002), which 8250_pci drives: after five
> s2idle cycles with pm_test=3Ddevices, /sys/bus/pci/devices/.../enable
> read 6, and 5 after unbinding the driver; without the suspend
> cycles it read 1, and 0 after unbinding.
>
> With this patch it stays at 1 across the cycles and drops to 0 on
> unbind.
>
> The reproducer, fix and changelog were drafted with AI assistance
> (Claude), then reviewed and tested by the submitter.
>
> Cc: Zijie Zhao <zijie4@illinois.edu>
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

[Severity: Low]
This fixes an enable_cnt leak introduced when commit bae94d02371c ("PCI:
switch pci_{enable,disable}_device() to be nestable") made
pci_enable_device() reference-counted.  Should this include:

  Fixes: bae94d02371c ("PCI: switch pci_{enable,disable}_device() to be nes=
table")

> diff --git a/drivers/tty/serial/8250/8250_pci.c b/drivers/tty/serial/8250=
/8250_pci.c
> index 1dda63be6b893..e9b9bcc3d7391 100644
> --- a/drivers/tty/serial/8250/8250_pci.c
> +++ b/drivers/tty/serial/8250/8250_pci.c
> @@ -4250,12 +4250,16 @@ static int pciserial_resume_one(struct device *de=
v)
> =20
>  	if (priv) {
>  		/*
> -		 * The device may have been disabled.  Re-enable it.
> +		 * The device may have been disabled.  Re-enable it, but only
> +		 * then: probe enabled it once, and every extra enable here is
> +		 * never undone.
>  		 */
> -		err =3D pci_enable_device(pdev);
> -		/* FIXME: We cannot simply error out here */
> -		if (err)
> -			pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
> +		if (!pci_is_enabled(pdev)) {
> +			err =3D pci_enable_device(pdev);
> +			/* FIXME: We cannot simply error out here */
> +			if (err)
> +				pci_err(pdev, "Unable to re-enable ports, trying to continue.\n");
> +		}

[Severity: Low]
Can the pci_enable_device() call be removed from pciserial_resume_one()
instead of guarding it with pci_is_enabled()?

pciserial_suspend_one() does not disable the device, and the PCI PM core
does not decrement enable_cnt on suspend.  Bringing the device back to D0
and restoring config space are already handled before
pciserial_resume_one() runs.

The only path that disables the device while bound is
serial8250_io_error_detected(), which detaches the ports and pairs with
serial8250_io_slot_reset().  Re-enabling a permanently disconnected device
during resume would not recover those ports.

Removing the call altogether avoids keeping a dead branch and matches
pciserial_suspend_one() and parport_serial_pci_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-c3-n108-v1=
-1-a3f3a7d95f5d@illinois.edu?part=3D1
