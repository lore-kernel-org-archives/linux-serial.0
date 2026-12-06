Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569267;
	b=aglRl9lWYkWYrbgtvA+bKTxx5CxMdA+JGe2xVCIxromu8pKeDRdZsBq00zAIgcQgduvM
	 EE6jikyyijb2MvpoQlzcY8/7hDddBK5PUtPlCL0JgyARskYwlxRijqQdqzPXpDY5vkW8h
	 lTnpjdXYYUB07mdXuPqBoUqfev6Ljdu2tkca0x9OuMzAtpG/wdBxmbO14eLDbFsHN9Wnc
	 DmTfBEHAv7DofhNW1REO4u5d186hJYlFkZ0HTl7chECeTbggrLEs1e7KbD7kNKI/dOf7F
	 WCqTP9tEzY2gefj4EpPZecJaX0VC/JX/Yt+/zFY5zsysjRxSdSACT9kWIgEBNkSG4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KzPMP8Lpu2Aao4ykZLM17+tOClXH8rYNbpWYk4U8fRA=;
	b=Ao9jTdV+1yWZgDfzdqOZVsP8QD5erLkDyNKla99+PrbCbFxd/iDyxoNyk1lyvATMIRf0
	 UpByQamOWj8DfFiMTSmJQemCeIuFDZALDdA9gID7vT/l/SUcY4UvhiO9EBzPS5zyrg/qp
	 FOhitUiOcvalYsemK1dV36LgogECrVUGoapuISY4lXR/M7+qjXceeu1E+sMkSS9dqcLwr
	 VPhfne/JPVrXymQLfmsdSn1pXAgdgWodKFlDDz3wnKz7yhkaE0uo2uVYwzNZcqjm+VhqD
	 fu9sGEo1XXZhiSipJeMB3csG5zsVmMtNCCR/h9ZVQc/7DXAu1Y8SLPf/lVyoqpYdWGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqnr2CJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BCF606A31F
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 15:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqnr2CJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1671F0093B;
	Sun,  6 Dec 2026 15:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569266;
	bh=KzPMP8Lpu2Aao4ykZLM17+tOClXH8rYNbpWYk4U8fRA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aqnr2CJT5HAHtA1VZ4pCrcR6hD42//KhrJNvokDIZaL0ECOfvHBAYHargTJcqmgBd
	 RP2em6LMihFIX8EnTI2UuwYw5+WPhsTF+ncpD2A2WYDhf3HydeyN3CDfNvQYI47KUK
	 cVd4EJxmTgj4tGHKuAdyIBI6e82RXID9uQ3oL96OhmIivbBCna1sLB54ZTVTj4vFHU
	 F5UPTB4xr5YYDGrzU2JB5hn/aXzkyxE1f08o2ORdA4bDp/dEWBtm16TuCyYKePbpW7
	 qzr1IGo6FK4Eg6WnPLqr2zTP0gcI4R61XvD5K5kZ88yXqVSjaMV0E37DAW64fhSc+5
	 1kMxOiLoJ7oSw==
Message-ID: <sashiko-outbox-252506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] serial: remove unused linux/circ_buf.h includes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bramuel Barack" <bramwelbarack89@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 15:01:06 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 8-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206145751.2575=
1-1-bramwelbarack89@gmail.com
