Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791540;
	b=DiUMWKOkW/lD/G9xY9OWcmqTa8v/0Gg4xbfqsBqoJSZk+Z1DrbgkCU8FqF49z1tNaLIp
	 WPRmmwVFVH38VqwmG5gW4PRc+OSW3Oy7pBB0eE7vmR6Ys6Jko5WcByO5dIzcI9q6g2fbD
	 7FKRyaIaTyx2QVvMXRRTZt6oplylE5B3moC0S4pUgLzGiRZYsZTt0AQWZVYHaUwAlnTWt
	 L8+c8MSQEKnQSib49OZTr6cOuqIF/AKpxf90zhddySYhmdNVlnOB3GMCOvu3feMBFeSJZ
	 1f0qWqYVRkU4KnE2stCPPDEQtCHRLnjrXtNghOGxMynf5fBbrMFMUkfZIFFLJuBGu4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lIe6thSFnWL7GNBYFVPLrYcFnELk8Io7++dH4tTPOpo=;
	b=UVnABMZc34ot+fokTggNC/4r8wO4J4vLoJXbT/UtTKtvLzDqYy4fvvDcnlvvBIVnK1Y1
	 3X5IJkA9IlL1OSKjAwNsN5L5q6ab/ojj62BiS5p2WnWLfjd4m4xhYhZS+RgU7Eza/lsZk
	 kyG95DTjwYGSHeXfUKUXbF1jzgz3Fpas8v+uhM3071yYSuJk14ywpUSmLi6qBj1tD1Iro
	 Ofr0yVZFnd0J9L+vaRZpgC3g1oMGiNcgYOYZwgH3p4b7qNcb6rjh+RDEtsUh3GykAeHEI
	 /jouKfQS6NtIHIz8qi92QyYZq4iweV1K1kmEJq99sXHuko2Itshj9ri4Zhg2bP/eyLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHJMDYKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB96606A31F
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 08:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHJMDYKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D111F000C4;
	Fri,  1 Jan 2027 08:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791540;
	bh=lIe6thSFnWL7GNBYFVPLrYcFnELk8Io7++dH4tTPOpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HHJMDYKEuJqvOTBo3oIQN3/wNmY7vAvtFT1OIBspM5GTCVsG+ciljCDDCSx165mZk
	 44adLPKanGnQTbTkIHEmbJzL7RvPJqh8lm+PdGPV0pFJTufKOfBLF1LvrAKcZz+mag
	 iARG9wCDu1OcnRPpRgL9g9wCex4JsAshMhk7Iqwi9DGCnrq3gZq2W1mTZAtaHg6ajL
	 jxDMa2zowIHxz6V0Wh2FrpZMXllKzPc2e55QDYzxTuMPBGh5ARAB2WupExSf8p+DNx
	 tU45xEwGccegX/pqLLolMXe7KeCH6XHRolmMvWTHmbbJpF/6sJ7yh87TkTfBsb963Z
	 VDFo5RWNU376Q==
Message-ID: <sashiko-outbox-294563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y v2] serial: 8250_omap: set priv->line before
 enabling the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20270101074558.620-1-liu1298662399@gmail.com>
References: <20270101074558.620-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:19:00 +0000

> From: Jiri Slaby (SUSE) <jirislaby@kernel.org>
>=20
> [ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]
>=20
> omap8250_irq() is requested in omap8250_probe() with IRQ_NOAUTOEN and
> enabled only in omap_8250_startup(). The handler obtains the port by
> serial8250_get_port(priv->line), but probe stores priv->line only after
> serial8250_register_8250_port() returns.
>=20
> The port becomes visible to userspace already inside
> serial8250_register_8250_port() (uart_add_one_port()). So it can be
> opened -- and the IRQ enabled -- before probe stores the line. An
> interrupt in that window makes the handler call
> serial8250_get_port(-ENODEV) and dereference a pointer outside of
> serial8250_ports[].
>=20
> Store the line in omap_8250_startup() before enable_irq(), so the
> handler never runs with an unset line. Keep the assignment in probe
> too, as remove and the system PM callbacks rely on it even when the
> port was never opened.
>=20
> Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for inter=
rupt handlers")
> Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
> Assisted-by: LLM
> Cc: stable@vger.kernel.org
> Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1=
791873876.git.jirislaby@kernel.org
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> [ jiawen: Assign priv->line before 6.12 startup accesses PM or enables IR=
Q. ]
> Assisted-by: Codex:GPT-6
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074558.620-=
1-liu1298662399@gmail.com?part=3D1
