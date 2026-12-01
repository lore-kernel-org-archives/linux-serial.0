Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101315;
	b=NCeTaJliG8sFVsw04wyQvgrotCZfNTWV+5d+NwXkWUB07kylrueBrjH9tqYSq3sX4SNw
	 jbaSJl5Xy+l43xM5Raldr0dluIpCJ+7k4qlLfpd2XFrKxZmOrs2nhS1p+ISuMrj9idtue
	 WceK7bnGs7dlXZR2SPE/32Jv7epos2SIgL5XGRzqasI9B7WUsLHBbEjkz+EW0faDUDSu7
	 TUkxrpAvDhTF/QsgpI+64yRHNi52GSYMXNVAETC7rWqEAKD6I8fAR9PsRj+KIdH+cOYHk
	 iOHynNe7ZS0Wxgl0vhke7fjPQfXAneq+D6asDFSs5kYlJ6Mv4eJM02ORT7yuujTHuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yUS0GvNJ6AQjc0tEDBECiFp5nEx+r2PZ3ZSYGPEYCIg=;
	b=mEwvPNOJw0WtHI5CbRHqX3s3QMMRUwQKmPQG0ttbly5pKjEINlDtM1x+OUDF6bGX/SDf
	 DgrrCqEzKyTS7zgndPQvDCOxrj2ZUlJrg/PTJSkbje47TGIIc2MvKbYipEY0mrcz8LLmL
	 fVOQ+yabmwSJh1EdvFROilFmdu4EkVmAMuJeyWu3NFpaPMny3U9K/ozOV4ezGjDRe5SRD
	 ZOwC6VAPww/jgGSeGb2UaZoKU9hd38wLo8zHDob0EABJjo94crENXPbKP0bBGeRjBsIBR
	 doV77f6MT78MfVOucfWd4s045UroW1VOzCFPz7/dYnUarM3caa1MuoJq75A/osTxczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFlhRZNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD26606A31A
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 05:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFlhRZNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574171F000C1;
	Tue,  1 Dec 2026 05:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101315;
	bh=yUS0GvNJ6AQjc0tEDBECiFp5nEx+r2PZ3ZSYGPEYCIg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lFlhRZNTCP1XestAsOI5MV7lMPg3dx9MaIUvDZfGdMmEGM8fQwFKAMUiqGMvI0B7c
	 LAmql4ArqzwTZTq2KJBpfmakmWkYA3anI3vmWqB5NEV1+QjnhMfLil39waRScKHU8m
	 oL70jMBDQadaH2ZuoZhvI0RECsDm3nY+S8YIuXJ9aQ37g1xZqRD7ieuIPrDWMa1nTU
	 ahIP28YIMYbk4eMSl0loWTijhxWLlt/OPZ9sxyr8h5nRuBARLVwuK+ZG7i7yTAjjLA
	 4bsYB6AUgq8rH3NnN5tTJ/3wnlqwWyt8eR0tq17BzwhjNlf7MQjbwWBnAuyBPf/MOV
	 5vlz0EXcuOgCQ==
Message-ID: <sashiko-outbox-242553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] serial: add Ambarella CV75 8250_dw quirks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Zhao" <longzhao@ambarella.com>, linux-serial@vger.kernel.org
In-Reply-To: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
References: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:01:54 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-cv75-uart-=
v2-0-12a661f9555e@ambarella.com
