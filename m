Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136515;
	b=k4rUN03edxUx+prcW4em3sFab5oOFztuo2zOHzEjq+d/OlzNFOvLUuira3hI0R5RqxDj
	 0z6w4d7+8Xlsgi9DZLIwd1AlQnCbaggqkFDnIU+QywlBsdT+gtDjds5IpQFUpRmRU67/K
	 hjvGaIEEJL+8slp6QaEV/PJjpqvYLKhxcv6xcSJVjphbUlD1h2ndxYJArf/uPV67I53bO
	 ND+XhzkI2mBTe1ZSkx+nAw2jgT7UTpL57YJHzWbGPoeYE8ZixneSxvP2HYQwKwm4CKn8O
	 /5QFUem78YJ40PJ/8014f2XNXbiNRqj2l7n+FUbUp0K5C5rWbmdD26RT7Kqqox1ebag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136515;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4L+pBIPIq67RD3Wz4urBnAvPXscjttO7niMCUvCx1mM=;
	b=upXSu9UPnQTUKiMb7p6Jk98sknlKrsj500bCZfaS0aJVw00TNDkPWpmsPLfULbkjAkPG
	 9ukBNiMFtPb8Y5a8W6ohDoZoq+fyzpDjOuaqVThsgZpwxkuGjxCOuJiEEFYWaaqFaBvDg
	 acpchrCTdua+QOS0GiSsJ+ud9nCXttXANTvFpWOiBZwcMEqS0+U3ipw/TaHUo97NeXode
	 Q3RUsgTEBpIUWfTURoK2J4ZOPXWT58QJCshpgCroqXOjafl3PPL34NuT8dsSGv+FBJWNw
	 kaQijj/fcb7xXCGC/evYRy7qjQXW1iiJcLpmHosVNlf6+PJ8LTGy1QRPtNHGgkyaX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3A6SI5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52406606A329;
	Tue,  1 Dec 2026 14:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3A6SI5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5771F00893;
	Tue,  1 Dec 2026 14:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136515;
	bh=4L+pBIPIq67RD3Wz4urBnAvPXscjttO7niMCUvCx1mM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B3A6SI5wzzdkiS7t/ABC4xHOgjI5csoUPeGPZGuQtI7SwzIpVx4Ix5teMHkYv7MF7
	 2FTZFZ8yr8gC46/JZti3b9GDkhiKm2EJZRQsmWqvREiYFWwMdGqRpXLnfjBGe4at/G
	 UR1mbaMY1tbSA7e1frcvZaLGkZlgEUuh7Ngf/29V7zvwQKnUNGGBM4yRRPGLadn4re
	 n53w8pNrDp3yqrjb+M9smA7pMr4kMSzw7f1GVyysqtlM53sOd41rkQFThxpPp9y+pr
	 ek17GnkPpwmnDIe52QdNl4+qhGZ1Ocs78sM8yLq0MB2wae8+E7/RG14iE92GlFUp34
	 Qjo3qLmrc74yw==
Message-ID: <4f0159b4-4c4a-43a5-b204-0f6fbaccafb7@kernel.org>
Date: Tue, 1 Dec 2026 15:48:31 +0100
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 0/5] tty: serial: remove redundant
 pm_runtime_dont_use_autosuspend() calls
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Peter Korsgaard <jacmet@sunsite.dk>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261031-tty-dont-use-autosuspend-removal-v1-0-7bdadcadc4dd@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261031-tty-dont-use-autosuspend-removal-v1-0-7bdadcadc4dd@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 31-Oct-26 18:09, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
> Joshua Crofts (5):
>       serial: 8250_omap: remove redunant pm_runtime_dont_use_autosuspend() calls
>       serial: fsl_lpuart: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: xilinx_uartps: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: port: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: uartlite: remove redundant pm_runtime_dont_use_autosuspend() calls
> 
>  drivers/tty/serial/8250/8250_omap.c | 2 --
>  drivers/tty/serial/fsl_lpuart.c     | 2 --
>  drivers/tty/serial/serial_port.c    | 1 -
>  drivers/tty/serial/uartlite.c       | 1 -
>  drivers/tty/serial/xilinx_uartps.c  | 2 --
>  5 files changed, 8 deletions(-)
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261031-tty-dont-use-autosuspend-removal-e821bc1ec476
> 
> Best regards,

Hi, another gentle ping, thanks.

-- 
Kind regards,
Joshua Crofts
