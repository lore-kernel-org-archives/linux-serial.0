Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317550;
	b=NZfbOVZ7mvKsCeDwjucEM5+oIhxH0AfxgFhXd3D4/Cq7oeWxKmaxwJW1CxXZpoVQYz0i
	 rqStU8FovU5kZFwC09xKUnitw8TPix5ItxzN7rrtMQu10u51I0eIwmk+wbHjprGPrKTfT
	 +y88y6uVuWNoEUuxLHtoW8XXEGgslSsb8/h5+e535vfBr1a8xHFOLYM2BJLL61vXqbReP
	 9+ZFk7cGWblheEVsN/c037WmZfT2/qQsVWJgWyjoP56ynqo9oiYLN/eUhIfNM0viQoZyR
	 3Bc8wL8kyzYHBFU1870wfTGISH40433Z0aRNf5GadxTdbmt3bdGwWoMiLmQUiUzP+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GZWvCz7HcGwoe0VkDlvRqJgKm+PAhhGov8e47p7agms=;
	b=c6n2WU3b/lKw/WlJeo0wNql8nwFUcxd0tZLjlVkmS+HP1MhklwjRjti2LHu1yZRqVJ/W
	 1QbWUWyksmtcK1fCiSyyjBUddgBR2hEHhc/ruJD5NdKZ6U8kUGRKUVUt3XbprDo5lZCyh
	 C2cU5Zt1liSA6i6g0gPzHc1ArdoH2mrN4uYcB3++F9l0I2gql3ilnMs7ryKGD0IdxXnat
	 PBlw7SlzZz2Dyj17WH5z4vRUVqunKrJHi4DPx/9jLGxmZA+M2exQKmsMGPeIFNboHS3Tv
	 CZJENZDjJTgMOcq2wTBPly3O+ZlMfLY207jkCAda9UwZe6fDpDlFYZ26p0i0SnHZ+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGtb3x9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11816606A684
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkGtb3x9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4791F00936;
	Tue, 15 Dec 2026 06:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317549;
	bh=GZWvCz7HcGwoe0VkDlvRqJgKm+PAhhGov8e47p7agms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DkGtb3x90LZiClsQikAcnIPkgS4na4wAGpoqdOAY+jkWYUjanBNCto2PropHavjuh
	 U5Z57jKbm+YWygR5EgmwGsUeSi7C8c+49todahqJYIZbdTDw/TWY15wqUs7cgvKC9T
	 +y41LbOP5U0rfzTfj4HmP6OAJcTJC0TfsUqAp//L1qnz2D1TDNXicXRvbZb0xVTuaF
	 7SQDDfD/+/efGX/0FTrEKvSDyTAAG1/EDkFznNIEbUh4PJSjKMEe5QjMwjlzGHYILI
	 c5nPbXOHoRfdza5EPgpvAZmm95Rekg59lcKonKxtMR2muv+noCBX//xyoPcPI3ZCMr
	 ng7AqAmHYy0rg==
Message-ID: <sashiko-outbox-270089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tty: serial: samsung: Use clk_is_match() in
 set_termios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charlie Jenkins" <charjenkins@tesla.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-samsung_tty_enable-v2-1-60286f850444@tesla.com>
References: <20261214-samsung_tty_enable-v2-1-60286f850444@tesla.com>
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
Date: Tue, 15 Dec 2026 06:52:29 +0000

> From: Charlie Jenkins <charjenkins@tesla.com>
>=20
> Each call of set_termios() on this samsung serial driver ends up calling
> clk_get() to populate the value of clk. clk_get() always returns a new
> struct clk. ourport->baudclk will never match clk since the clk reference
> is newly allocated. As a result, every set_termios() call needlessly
> prepares and enables the clock handle again, and then disables and
> unprepares the old handle.
>=20
> Use clk_is_match() to compare the underlying clocks so this is skipped wh=
en
> the clock source has not changed.
>=20
> Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-samsung_tt=
y_enable-v2-1-60286f850444@tesla.com?part=3D1
