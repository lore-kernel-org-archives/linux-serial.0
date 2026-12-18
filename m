Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601778;
	b=o31d0vkK6pWTavqZk0QRJYtzBX/n9BqXTRAkE8IcpL7HCdvNmkzDZizMiL5iaJdhH+Z0
	 TswHqUhzrG2qrmbW8bTu5Pr+tjODIrE0GMmp0PS98ijKERqwoO2D0UBlux/D4hQtu1IzT
	 FhRQ7byXuaIQT4K6hD75YlSxlCc0AdA48DB1BsHJYub5W+rInnR+kJ2UhTPJ5siBxKyde
	 1djq60+5vG6bMdOjtupTCIiC2/puKH1mTrjgo6FvdvjJ+pwUp0wLd3Y92JLYH21kLUKAa
	 efLN0OrVgFASv/r3WBl9oYn4xmUywjrZNCzufIHE3jsx89hih1cGwHNm44VJ7jN+Psg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PoUo0oKQm4yvrHV9UMehysyGHWVNUEX5dddeG3NOTP0=;
	b=HLZbXTusnu4A+tioHSlyc9Hcx1ol2y7KxtgeNIUQakKd0H7EZbqtMq7X86M+NLPPPLI/
	 rUnLHYvJPPECU/VwiaBxupaD4Y4ObXhWlZcFKyhirO4tEYYqHzHjc0XuqXnpvR5p1cx75
	 HxUVHthw9Dtp9guTyTGGrWObdipSg/xOVx6DWlLDRoySPnJiPBA5+XenOyliWOZDSNBz0
	 X9N2RWD64DugU+a+H5g3qKW3PG3YhyhswxUtY4Sr0RUYN+WdkSTaqWahQim0tWEAMF8E7
	 wO1672g+wXNAwCbyr+I3qJ+oR74jQDk480RSHKLNfrf737sLcmcHj89qGGkSivUIz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgMfuULd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80481606A32E;
	Fri, 18 Dec 2026 13:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgMfuULd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82E91F000DB;
	Fri, 18 Dec 2026 13:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601778;
	bh=PoUo0oKQm4yvrHV9UMehysyGHWVNUEX5dddeG3NOTP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NgMfuULdPPAlNCyNaebFlDJZ6KE3NcWxy0ebF+/7cVsWOAxMIIY78c0P7F192SeT+
	 QtufOMc2h84RZRcCuKTSipDZGp2chcqe3I4G7q6we+5ekvC4hFGu+AMF5iIS8Qyb6s
	 ipyGZFqTfA1wzQp8wy/jYYIIeShIJaIphWmGBCFT/y847tVP2eW/SoY5FQ6eQQc5x0
	 bibFa1SD2Tu03YemHT2keRe4q12Es5VHqTSS/mkPEdKUOAeXV2Q7pQvmRx5/tt2c6w
	 TebROXtHoO0L9E8kOZwBM4Sxy22WCFyylZVQTMMtBEdYlYFxbOlDUDOW1saVTbyFVA
	 f739JEfHXlNqg==
Message-ID: <sashiko-outbox-277820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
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
Date: Fri, 18 Dec 2026 13:49:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: serial: commit message contradicts cover note on
  PCLKSCIn mux
--

commit c5d9e4538fbc485911079f0672d0e1829373cecd
Author: Biju Das <biju.das.jz@bp.renesas.com>

dt-bindings: serial: renesas,rsci: Document RZ/T2N support

This commit adds the renesas,r9a07g076-rsci compatible for the Renesas
RZ/T2N SoC to the RSCI serial binding with renesas,r9a09g077-rsci as a
fallback.

> The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
> RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
> source mux has an external clock input. Hence use the RZ/T2H compatible
> (renesas,r9a09g077-rsci) as a fallback.

[Severity: Low]
Does the RZ/T2N PCLKSCIn clock source mux have or lack an external clock
input?

The commit message says it has an external clock input, while the note
below --- says the CPG mux lacks one and is handled by the CPG driver.
Clarifying both that point and that the difference is in the CPG would
make the fallback rationale accurate in the permanent commit log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-t2n_serial=
_bindings-v2-1-043164b3527a@bp.renesas.com?part=3D1
