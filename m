Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429646;
	b=sbHTKji0U7hUcgzF7V9F5NBRACWW3LYBx0OE2CAXTLMVby4iBTzkr4lSSgR9elmVeFia
	 yHm3NeloxiVMcWrChGgdCeh++r40UNtr+5hWFx50CCBYye0KHZ8B9UChoWN8/jeW+1gZ6
	 Y5dkn66d/PCSuJvWseq6SFEkWrCWtSl47p8/efvZUBIVnPWG12+X1TJBlCYUtKfzNxR4d
	 AZQ4cuyFw8mqR4nMGrh6rurCF8PNL9jULYccXruY/RoeAdXvElmTOsTkWP5KJrzGg++rR
	 E3fy0GiXiTyYNMCo12aqXhl1QZY9o5GmGsRrGEH8JJ0H6QkbALRlA4r8gC9kvZFDgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XOuOiUnUkmoIvSIQonG2S8PSHULX2ZHn0jfsX8hwFuE=;
	b=H72JwSWtW8UzCcFWwGaxY2ITEiG0BFTlLvN+C8s8rzkECIueZgZTI9kbGudcAgSvT4Zv
	 OX1p1mHp5v2fa2H6eopa7Q7mOzmBRjEj94mxLV1XBY6dgPr5tZK+nqpYfTiTXP7GBQU2l
	 rEUnDZT8sifslINGZxsGcrkKVwphgBOe3fcJLyrDrXrHuTjnrPgBsSg/Bt3JSOAthoPSq
	 TLHTVhjyrw2GAceBhF/qu8/9JHKUySt2+DKtHVsgIH0mK+flKyRWBjaRMcPqtDrJEAQXE
	 ApTYyWzUwlk8Dv/QhVRV7BsrebJiMmL/cRmgpb28TZLpzcqn031xQZonMWTCf1zREtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIXQkND8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BBD606A321
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 14:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIXQkND8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DF51F01562;
	Wed, 16 Dec 2026 14:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429645;
	bh=XOuOiUnUkmoIvSIQonG2S8PSHULX2ZHn0jfsX8hwFuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HIXQkND8JBnrDnGiACKyagpimHUmWMcmbGeteQplD1Zm5W5WQkfiJGIIaSJAhal9T
	 ZnrWaHwt3ssxbIXpDddEEQVhEce03r3MCskffih0oQUuH/649bNATrmtT5g5t/H8TR
	 zIK9bH6QU2m48BVnLZYyfusbkUv5UAByTjqZ+lt8aoO5+dhnTpGSDBB6zve8E9PKK6
	 uSaGQoU2uRHJFfeRaFSQmhJM3Fv1khYzDWM/V+uxTCwMo4d6UkZ6RNEwEFz7CHMgeb
	 J9jVjteLWcrfjA++T+ZGaSOwvt9rTz6rcrWGzRJgvWCTsqYjwFK4Wye8lkJz9bxjCs
	 ++BYkHfN1FkjA==
Message-ID: <sashiko-outbox-273137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250_pxa: unprepare clock when UART properties
 fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc2VyaWFsQHZnZXIua2VybmVsLm9yZw==?= <linux-serial@vger.kernel.org>
In-Reply-To: <vfl2Q3AtcJmufMZce4BbTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kKV_QJBbcVTunic=@proton.me>
References: <vfl2Q3AtcJmufMZce4BbTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kKV_QJBbcVTunic=@proton.me>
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
Date: Wed, 16 Dec 2026 14:00:45 +0000

> serial_pxa_probe() prepares the UART clock before reading port
> properties. If the IRQ provider is not ready, that read returns
> -EPROBE_DEFER directly and leaves the clock prepared. A later probe
> attempt can then add another prepare reference.
>=20
> Use the existing clock cleanup label for this error. A KUnit test with
> an unresolved IRQ domain confirms the clock stays prepared before the
> change and is unprepared afterward.
>=20
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>=20
> Fixes: cc6628f07e0d ("serial: 8250_pxa: Switch to use uart_read_port_prop=
erties()")
>=20
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/vfl2Q3AtcJmufMZce4B=
bTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kK=
V_QJBbcVTunic=3D@proton.me?part=3D1
