Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548752;
	b=XO2wCpLlwsGF3MgXJ69vvqDb7vlSNmytO2YmLv3IWYDGSZLY9VkM5J1thJw4p5zE0INw
	 P/0bItw3fLFKcLHbksOX5Rp9e2pceMX9Ue6Rtt3v40LjflRuy7UQ+ObRwHRQXLVEiMa2I
	 qieMTQSBguWTVJRy4DQTGCVY3GD3RjQoF/ar1f3ak7Q2xkgoXT9ujLQaJ7rK25QL9e1dk
	 q1s1OMuT/h201Ygwros7J+SdzFR1TCjR/Npqz+B1/DkOM8E/K4l0NEGvLjutDiX0sX//P
	 YpTtKsGUL+/WktvDICP65+jL1tZ6r6H3WfAHcMB5Dy5TT7JoBZb+ounwSSGLzY9J0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j4kGNjS/nM3ty4X1ZE9L5SkW2IqDA/E2GCprjhl/E1w=;
	b=MOmJ2tUlPn8hZgFIi11hS8qnlkzz98g9IqGWa9zf/xzqqXXwrh7cPmMy8XfNzL0z5mUg
	 5ok6KmRfW/kya7VTJ7b4WxtA7Be1hGbnkVbFm6VDjxhvlN0m8TO1EptywA9m2zzq2fN2v
	 3niEMOsdq+bD5zXsaMFalH9HMMUDEBXiiweWAGh/pnMk9rEF9JEQ4pGtsAyygYKE9BXBz
	 4xyCD1ADSs4YKobxUV9dd39/U4wSi4tR9R+nlx7TJSNCjFw4sQs0bR9Btu6TSEl0zLxrV
	 y5ei93uDIy+IgdBM1pSGs9kUbaP3v1ha3ub+LQBHNPmLhqV2tlgnvrUeF+4kTPi5hkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfmTM6Sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC269606A31F;
	Tue, 29 Dec 2026 12:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfmTM6Sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2306C1F000D9;
	Tue, 29 Dec 2026 12:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548752;
	bh=j4kGNjS/nM3ty4X1ZE9L5SkW2IqDA/E2GCprjhl/E1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VfmTM6Sg0lsJhnZRdgyAQy7Kg46iXA/8ZSozp9HlhWL1S8lTvfQBnE4X0x+uBWMmV
	 qAlS3t3RbKT57LGiNxJvyQbKDwe38mLaPDyvB6ooOWDZ6SFX0QBLgo0ST6zoLy/3Xp
	 aQKvXedNZvOJ7V7YZBsjdX1mnopwaU1D2ZZR8BBqtr+ZJeX+OgROGxAIKQ7j0FRmNZ
	 HbyYqt7htRIRGDysFDb/LCyShmkeucPhR58uKjPpzBZ579QeyJl9qMT/Iknmn0YlID
	 bHCzhUdT/U70a7j0Sgo/491mqa68kqq5b4SBDMANI5oY8qu6x2CFPx5zQ3RQp6DYD4
	 VvzjRQHQow3gA==
Message-ID: <sashiko-outbox-291542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] printk: make the braille write path work without
 CONFIG_PRINTK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Esben Haabendal" <esben@geanix.com>, "Samuel
 Thibault" <samuel.thibault@ens-lyon.org>, printk@lists.linux.dev, linux-serial@vger.kernel.org
In-Reply-To: <20261229124402.30726-2-kaloz@kernel.org>
References: <20261229124402.30726-1-kaloz@kernel.org>
 <20261229124402.30726-2-kaloz@kernel.org>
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
Date: Tue, 29 Dec 2026 12:52:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] printk: nbcon_can_proceed() !CONFIG_PRINTK stub still returns
  false
--

commit b44cd00d6e234b065ca2c37bd2d5868738867699
Author: Imre Kaloz <kaloz@kernel.org>

printk: make the braille write path work without CONFIG_PRINTK

This commit updates the !CONFIG_PRINTK nbcon stubs in include/linux/console=
.h
so that braille_write() can acquire an nbcon console, populate the write
context, and enter or exit unsafe sections.

> diff --git a/include/linux/console.h b/include/linux/console.h
> index b5f42844f1a43..db69fdec28b3c 100644
> --- a/include/linux/console.h
> +++ b/include/linux/console.h

[ ... ]

> @@ -690,21 +690,33 @@ static inline void nbcon_cpu_emergency_enter(void) =
{ }
>  static inline void nbcon_cpu_emergency_exit(void) { }
>  static inline bool nbcon_can_proceed(struct nbcon_write_context *wctxt) =
{ return false; }
>  static inline void nbcon_write_context_set_buf(struct nbcon_write_contex=
t *wctxt,
> -					       char *buf, unsigned int len) { }
> -static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt)=
 { return false; }
> -static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) =
{ return false; }
> +					       char *buf, unsigned int len)
> +{
> +	wctxt->outbuf =3D buf;
> +	wctxt->len =3D len;
> +}
> +
> +/* Without printk there is no console ownership to lose. */
> +static inline bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt)=
 { return true; }
> +static inline bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt) =
{ return true; }

[Severity: Low]
Should nbcon_can_proceed() also return true without CONFIG_PRINTK?

Under CONFIG_PRINTK, nbcon_can_proceed() is an exported driver-facing
ownership check with the same semantics as nbcon_enter_unsafe() and
nbcon_exit_unsafe().  Leaving it returning false means any nbcon console
driver calling it from write_atomic() or write_thread() would treat
ownership as lost and abort braille output when CONFIG_PRINTK is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229124402.3072=
6-1-kaloz@kernel.org?part=3D1
