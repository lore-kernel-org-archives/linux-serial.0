Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239890;
	b=HkfpPBNSccsvx/k3j+RNpketzMol60b3afrcXpP/XUi8bC2dmsoeL0cBVh0i501VdRhd
	 dkBdbQfu8ZljRDCTwpsP7iO3giUcf8mi73YHQNDETIavMMczUmeW7hIPb0r///yJjMjXI
	 mYt0n22NQos0x1vAuuHxqxAaAP+8wL1jC2teGvgkaFMshMES9aw0TF76bAc9W/2NbJOSI
	 U/ITKaC8AEiS0wZBpGkDBdOU4tRoiL8kQIYQzEfG+TgzwLvZ0pheo9jwhbU1bOdN9Ia84
	 tgZ9ydEtaHZUnVWNGLSNyjiXbefD4dminpI3I8uDIjECCoVpGO56bxJ/0EYF+BpTVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239890;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z8LRP04cRdNoOcPjQpJY+SMPq++fz3ljX+izsr1ssgo=;
	b=fJ1/msxXVRm01U80mjmADTMzYZgD1PS1gBSLqDW7F6RT9+0ZpvTNDA/dM6W4h1H8UFvP
	 fzN43taRNJRJvCSGEHAf+YNW0EpiRB/BghJPADy8jIZcn7Ju0KwrZIMsZN4/Ff6v+Gx+s
	 DR7OBHqT5/ex10NN5lJ/brxDz3LONicvdtfgX1Id/vfgSgSpLRumFewmufSoSgM6Ky9Tt
	 B/b8+MZ3ijktLGBY8TfgumAhaNA0masd5Zu5+OiIvSzCU3Wbx0V37aSgvUGIG/SYnWa1l
	 vV0ufNa3mBrtUe44Dm6v3GdLSiRcXRe+2no30lrWmpjtoTDg3AIYwCdesuLHZVRe/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mU4Xi/xD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 73E9A606B5AE;
	Mon, 14 Dec 2026 09:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU4Xi/xD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 344481F01568;
	Mon, 14 Dec 2026 09:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239890;
	bh=Z8LRP04cRdNoOcPjQpJY+SMPq++fz3ljX+izsr1ssgo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mU4Xi/xDNy1itWNJSCWsg6IrB0HYFOL822KQltjWXQyviIMSAkCo1FULCVtxlViBr
	 0/N2dAg1srJjCVMq9VPKr3t0csGyaz4WqpIq++odMWZaqf3SjAlaX/KF+XK8o0tzLR
	 DyEj2/JSIXGsnHsljX4Oe2bKp5ADS27TvW76jUW1TeUE4G3JOE7okwfRiUl4ceBVGG
	 GCLvR/GmM6ODc58EuZeaWQSFQRVVgsRU1DB9wH+EyJM54E61hTJmk5LLgzXBp8JiyB
	 8MGvP40FiqahlZ6f+ARVKSr5d2ff+dEj9/CyAtbzwlnh8jLqAMQOMtOpch2vUIGMTz
	 LPVOhi0L25Wcw==
Date: Mon, 14 Dec 2026 10:18:06 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Praveen Talari <praveen.talari@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
Message-ID: <g66rsiqezyp6uclo5jcq4btt7wdymxgvma27ejswkjvmxmj5hz@iiw55qyl7uj3>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>

On Sun, Dec 13, 2026 at 03:51:37AM +0200, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
