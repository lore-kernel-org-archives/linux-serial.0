Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079399;
	b=T3OG5EZXNQ3a3gk/zcNCinduJUs92dNcxZGQcAgCm5rE1fq69JTm3boIXhxNK8fdkTUb
	 mNsWsp4QC0+6RR7B/2YInv31qy/4QWIAlEBCd9g943kJGK4bLuOr3EPzu8tQ/z2qEIUsl
	 E2TB7JyzBa4ZYU0rjV3PmJOEb+ENnlNesip9bJ17eR/DHF7f+21p6PK1VZYxjH3cEaM0B
	 qIdFzd7yvil3e76RFyP624wNTgWw8+C4HrEqNcZutDfs9E2r3tu9Exd22sCyGRzkHIvWr
	 672RFE8Vjq2iIotrtn1KbJpbxiLgQfKG88BVgFU5bc/UOabavYUUeOZBFiReEmagP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=l4UAzSQURTImi7ts/ursv5aFYBGP0vlQhZt25FO3dKo=;
	b=4Ku0y3FNAERoeebeI7WBYFpS7QqrM7Cw74exS4l+ejJrg85V4PuZU4IbEfa0pQzGafV/
	 fBQYHOoAh6t7JR9BhHVi/gx9oh4P6rjjjuxb7wLCzwaFzcJ/+2jXxy8kcDybwpycdxTpV
	 0Xonh/8T+sutI0OoHj4DaZ388oe42LPo4nGE/F8oWJzbiRvVgRG5lBIR7BOSJU4OL1AWD
	 1x66voD2Q5J+ZK1fD5oGuEj3tZLqxEHVSEv23Fq+XZD1m02b8GrNCrCAYNqgffeGaka4x
	 vRtNBWXgickLzuTM4JSdo0iBq/LQzP86AXxJgD9voFLE1BItY6zuaqgW32WwJqZsUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArnCNjWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DBB606A31A
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 22:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArnCNjWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409CE1F0089B;
	Mon, 30 Nov 2026 22:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079398;
	bh=l4UAzSQURTImi7ts/ursv5aFYBGP0vlQhZt25FO3dKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ArnCNjWu73zhGbf1yUe1Zw6fot757ilqgssgJe/keLXam/AYC8MlFniVEdQeu/ovK
	 NKVga6QveDtvG5eUOOihtryAZ3Sld7YdZShdM8gjfsjYQiUmkrKR/G9VHPOVStpQYZ
	 sZQoaTYlh9KUf6cfjzJ3aIAU4Iz2Iku3ojbnIIZdsWtlMxFqpOmpY7DLOOj0rbAwV7
	 OGNaVnjz/oI830usjxEX7AezUnAK0HpVobAQK38mYVbUUWA1R4GuOEGwDrkGfUVbCf
	 6ttuTCQe1icY2k+hLKTlDrGNqABGntV6ma6gpJDWxqJ1NUZRfbFJg0eJbGPIR5BIDs
	 ZRjKZtohfDFuA==
Message-ID: <sashiko-outbox-242155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pps: clients: ldisc: Fix uninitialized info.echo in
 pps_tty_open()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261130225404.97988-1-irogers@google.com>
References: <20261130225404.97988-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:56:37 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> pps_tty_open() declares struct pps_source_info info on the stack without
> an initializer and never initializes info.echo before calling
> pps_register_source(&info, ...). pps_register_source() copies the entire
> struct via pps->info =3D *info, leaving pps->info.echo with uninitialized
> stack contents that are read by echo_show() when /sys/class/pps/ppsX/echo
> is read.
>=20
> Initialize info using a designated initializer so info.echo and any
> remaining fields are zero-initialized, found with Clang's
> require_explicit_initialization attribute.
>=20
> Fixes: a0880df0ccde ("pps: serial clients support")
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130225404.9798=
8-1-irogers@google.com?part=3D1
