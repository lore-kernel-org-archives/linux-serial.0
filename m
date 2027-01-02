Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884151;
	b=bDSo0XZsn+4NKLG7BgTToRJLEJG7bFbwPy40jnkMIvemkD3usjXn6ZkLl4vj6xK9xtGH
	 oJLk2jokFQ51E9h4b1h2CdvCcaP9txrHZQz34nT6Nc4XotWOV1ZcdPFvHN9qkDeIQK0iw
	 2mTlf/gJgPsB93HjTe70GpJ2bmkHrip5fRhd3uP8/3cEV+7M5YAD4vr91V9mo7jnLeTvl
	 CfFgt9ddOCgeVOPjnz47GNbJjAmvQ06U4AhMDU58TQ9B4Vr0hV9k4jjodyiq/cXoGuWVt
	 8vXpzRt5MXTu8OOaI2MdHaesqdmehD80yZFGYEsLbjcjjiuf0+2s0RQ6resaCIf5m4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vU+ypNCmtuk33MDzqyGSXUiXo2R66WNUWkWMD5MGlCg=;
	b=viPKywT+GtjQvCPz/OyfM4STDXHU9Vf03PQWmUvZ33qcrQ6dehwCk+6oHsnUh9T4Of1O
	 u0s6EglEC9DZj32ZkyD5zGbHt5vr4oyIRiLMiERZnM6y2JafsLq31N8RTIUwWDjdOGcmj
	 T/r3D7hIGqixKMunx5aWk/+J8CynevkqN26Q8MO3dNl7+KE1jF9X7Ebn8ECxtrxaOpJl1
	 9wlAnqPIaWBa9UKQ4I7uTC5wwF94zJIytQ6ArnB8n6f1WfJexYJJVE7OfZKLO+X1/qlU8
	 Tyn4Gnxhs1BBXPwZru8Crg4m3Z+VeRBG9jY1oNu6MpzC2j6cKT9zlTaOCRvkq8wlEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgRQTS3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F9F606A31F
	for <linux-serial@vger.kernel.org>; Sat,  2 Jan 2027 10:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgRQTS3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376251F000C4;
	Sat,  2 Jan 2027 10:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884151;
	bh=vU+ypNCmtuk33MDzqyGSXUiXo2R66WNUWkWMD5MGlCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fgRQTS3AQ8rteP1bJNQslQ5KjJaBRRBZyLuEy1BArdr2vUN3FSJC5C7KPxs+EUjH/
	 2XR++97zvh301s/wFrDxD/dsNJTAVF/Qeue7WlvpWdZD8QIutE8fOLS3kM9Mj83lKc
	 sJp6jjQxbdDLBHyytndFalsaX/qrm7Bt1j3ueSwdpuk8Veiux2QztkCqkHlZL1NuNc
	 ekhQjJNFCBEg5Rxd5pZw0DYQk4b+IY9fmJJxr9W1aQvj7zEAQzQHRDE9+5jyMF4eN2
	 FL2W0ufTav0IYZl2TrwnvINlUea3Yr3kaHk9PRmOtkX1ZC/TQFDbdjzcSa/XgrKZC4
	 y1SdByjtps7Nw==
Message-ID: <sashiko-outbox-295297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vt: don't draw the cursor of a hidden console
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tyler Ross" <ardentsynapse@vinculumcloud.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20270102-hidden-console-cursor-v2-1-3f93c3eb456d@vinculumcloud.com>
References: <20270102-hidden-console-cursor-v2-1-3f93c3eb456d@vinculumcloud.com>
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
Date: Sat, 02 Jan 2027 10:02:30 +0000

> From: Tyler Ross <ardentsynapse@vinculumcloud.com>
>=20
> Setting a font on a background console with KDFONTOP, or writing its
> cursor position through /dev/vcsaN, puts a stray character on the
> visible console. To reproduce: place the cursor of tty3 on a letter,
> switch to tty1 and set a font on tty3. The letter shows up on tty1, at
> the cursor position of tty3, and stays until that cell is redrawn.
>=20
> Both paths call hide_cursor() for a console that may not be visible. To
> hide the cursor, fbcon draws the character below it, without checking
> whether the console is on the screen. The soft cursor has a similar
> problem: its saved character is shared by all consoles, so it can end up
> in the text of the wrong one.
>=20
> Touch the cursor in hide_cursor() only if the console is visible. Still
> [ ... ]
> Fixes: 9477e260b7ca ("[PATCH] fbcon: Fix screen artifacts when moving cur=
sor")
> Cc: stable@vger.kernel.org
> Suggested-by: Helge Deller <deller@gmx.de>
> Assisted-by: LLM
> Signed-off-by: Tyler Ross <ardentsynapse@vinculumcloud.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-hidden-con=
sole-cursor-v2-1-3f93c3eb456d@vinculumcloud.com?part=3D1
