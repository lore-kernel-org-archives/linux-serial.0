Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409124;
	b=2k0mHvjOiPB3hvQB9W01eYHWfL5o/acVUZ0hByb6+UaPTQ7OHRCQzJf8uyVsR9R61d0K
	 4tLIqPcD794yzkIIPkc0gs5jxWUHZ0E1XHQ26khHBeJ+90jIYakWSW1d/GYr3SObo+J4n
	 5bRIL8oRdrkcEB0YCLn3VrOfILrMoVtzHsNpDkS3gz7lfvOCP/VYPwiTR1zhImrUuM/mN
	 QFSXNQx2cXVMjFu2p2Q++9X22JrVAJboGeCa9aOigtuKx/Gbo08ZaImfQwTAM0ZNJpLI0
	 MvgYPGI4q/Ue9/A7R3InACJrE/tjzwAUa05Cw+eQl59Fb6Z+gH25mi0c+ajRkBoSrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mlyfoWeC7a1qDsxHgmCEd5daGV2XIyHMlJ5EevXAXHU=;
	b=OJyF1b0Bucxf1mvOZrv1oLZarSdMIdJhBDCTfA/EgE7fC1UgjO1Ge15ePDhQq/5Wik++
	 qJgrb6gY4fWHS5sRYG6sr6Q9dMFQmf+9R5X34rGR4o2YQxROcY6Yzv3jQd9j8DLqyPl3t
	 rl8rbkUQcqSY+n/kI4QxPGg6LaGHlpByEDispfLwmGqEx+kWlOuvgIJxlsuqqDukOIRP7
	 JDGeGEDqjVgJ2BnPQaYYFpdlEZiRV+crketUgLuk8Bka80K0fr0I4IqCVn7UgC/iQavjd
	 WxyCekutXkCp+u02emx1Mmc+Hlrpss9thFJfuzRvb6+7ezWkHohgEder3V++s3UPvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WQW/HlZW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F60C606A31F;
	Wed, 16 Dec 2026 08:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQW/HlZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A468B1F00936;
	Wed, 16 Dec 2026 08:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409123;
	bh=mlyfoWeC7a1qDsxHgmCEd5daGV2XIyHMlJ5EevXAXHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WQW/HlZWnL8D+OjN+jDcHFVxPfvH+vdAu5Bed+lpolmfHe2aEPvA5Nh29SFr/oQCe
	 cI7c/APxMGPSbzKE9gQ3VBXvjS3yJqfAv2KSRU/S5+rccS/Qby+iOUSVoze2UFaH5q
	 /ADlibVn0ig4LpZ5foLujq2HAL7+xikeGylEpPEJ5c+nXuzGkXNsiWx6/SANyjr4Ff
	 iUxi1VwEExc1zZNB7kh5XFYUN95WISy05C8CQAxbc1k/pa0xW5hLOoeEtPwRARkkHf
	 0UnoyhKt7DCud2KMhySjE+0up52eQfBMOUqXC7GY/+1XoC7rvqG29UrOdpwxtdz4gd
	 j9uTQg5Gb011w==
Message-ID: <sashiko-outbox-272474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
 <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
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
Date: Wed, 16 Dec 2026 08:18:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250_omap: Fixes trailer cites fef4f600319e instead of
  c26389f998a8
--

commit 875a35ec66332888203d71984cb595b6d9f723ff
Author: James Hilliard <james.hilliard1@gmail.com>

> serial: 8250_omap: quiesce DMA IRQ handling before shutdown
>
> A pending UART interrupt can restart RX DMA after the final flush or
> restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
> before releasing DMA resources does not undo those register writes.
>
> Check the existing DMA shutdown gate under the port lock in the IRQ
> handler so a queued interrupt cannot restart receive processing after
> the final flush.
>
> Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
> TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
> timeout workaround, which updates EFR2 outside the port lock.
>
> Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for inter=
rupt handlers")
> Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
> Reviewed-by: Raul E Rangel <rrangel@chromium.org>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  fef4f600319e ("serial: 8250:
omap: Fix life cycle issues for interrupt handlers") moved IRQ registration
to probe and switched shutdown to disable_irq_nosync(), without touching
omap_8250_dma_handle_irq() or UART_OMAP_EFR2.

The premature UART_OMAP_EFR2 clear and K3 RX DMA handling were introduced
in c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3
SoCs"), and the older non-EFR2 DMA shutdown race dates back to 9e91597f2423
("serial: 8250_omap: provide complete custom startup & shutdown callbacks").

Should this instead cite:

  Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs =
on K3 SoCs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-ser=
ial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com?part=3D4
