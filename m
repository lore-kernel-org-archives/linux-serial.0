Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554857;
	b=sJVE51YAQ+z3W6pOBqCw+cVuIqdLeJJHElZsK/KM24zxMDG0Q7/3P1LwNIhVQFy+7QxE
	 bKJcrZRJvbcyIff6gsNbo2/VvgZDHJq5j/ozKCCjhfLN2UQqMjRsY/UhlRFeoHwftwFiV
	 dNC08bok+0scCoElzB2gdB3eue/lQQh6jRNVJ40PQBP7hKpdETjYPKbOwJqO63Kc2WXGu
	 ZRinKepQzyIJ9znrMjBmNdrHIQAnAgJwfJ5/oa/yeG/unsNMKF8Qr2DqwpwkHZVp15Phx
	 SuYnzBUKuqgEi0jG6FmfvvW7XdJ9GOlFesnXeqA5WSKQshOXjJ1n/Gkbmh/fWLE7YOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aVwWWGhhbluTL+l/qEY9BKJTqIsxHZILDTzON2um/qw=;
	b=T1CrtSqpwlnHsMYG/DRSfkqCA4TtCZXTzowvPPMvxKJuMonwzDRYAfF8or3h1xf1ERoq
	 LUPsUXkOy4dfq+01p/bOw4AX7Tit1EhQoFesWaqePDr6vUKOHP+BtHKOeOHb/OWJN6X/1
	 QxidFrpSqUpvrBxXlieP43GecY0aoHVsqBAa2VXMDCV1XVUKzYnjAeJ4+u+BL0FlbiMGY
	 B+6UqpaNQ2ffRIRokj7cjfn9fulWfeyGALChSPv6Eu20A6e3tgye2g/PqRo0030s+XKSF
	 mnA6dSrBCjKNPFP0zUYVJMNc7cug0Kbw8XtcSpfzgrMiOgIs4fXzFkTEhb47/vYQc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSmcHMqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A2F606A31F
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 14:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSmcHMqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5D11F000D9;
	Tue, 29 Dec 2026 14:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554857;
	bh=aVwWWGhhbluTL+l/qEY9BKJTqIsxHZILDTzON2um/qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JSmcHMqxuiZnxLC+b9gH06NN5gK+7iqIy8ubbP+jHtqz9LrhkvVFHkjHf1mKOUmhQ
	 os3q1WotC9IoPn87hO1QTKhGy0QC4iC7Gb/WSCs/rla7lvEd4N7AIDjvB/49obtXcS
	 rW0Rh10vBWeOLn7hEHC8R9/fxZTswwF4UnSXIAcbfEDE0c0wzagHzoPap+9Z3/IONp
	 ArirPUqzxxu1FafEGFLEMX4T5/cOggRmgSX8+GdaYTY5SjcGfvRCCa7KDHwUivIBOF
	 WSu+IqQNRrMgeIMwcOdqn+9lA1VDVjSNXy2qMEkrDyynd+x+ULyrVcqQKIAzrtaHSm
	 t4VAithfSiDUg==
Message-ID: <sashiko-outbox-291652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the
 RS485 emulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicolas Thibert" <nithibert@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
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
Date: Tue, 29 Dec 2026 14:34:17 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("serial: 8250: add serial8250_type_capabilities()"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229141946.9411=
29-1-nithibert@gmail.com
