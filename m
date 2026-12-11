Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002865;
	b=D72fUbJzob8HMxRegFc6PMbzS4q+BaDYsO8m5q0WxhaRCIfAZcjodTEEDmgP4AiugK55
	 rnio8ihwJfYFZWWWM+3i9CUhfbGxFHApLqC8EepSM1Xf6e9NcvP04kybSlEjs1JUTzipx
	 2yVeWR9qxR+8Z4xqIOnAHJvjwT7nnlf6kajWXIZQYTTprEoglQdKItzLX8nCzIe4X9TNJ
	 GuTgDq8lHvtEpN4a/o+dJp1tfTYTYjeLMSHmATl0uObxSHhc7admo3Dr+d8gL9TGwo/rw
	 iH1o86bipFvTKmbuEiavZgzLPmu5pgeDTNvsSaOweowvCnGlXXqBmCgulG8ccpmaXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2656b2zcfaM9A9WvTdSPEcwUDykPN/9vwchT/GLZjDA=;
	b=C18Zn79UL3Fldf/mGMIm1gGeko2YmgTlj7+/sbWU3lNNA67RMV+6eBA1deoCazm58fv8
	 +kFaM8aU4cp1MRZiAR+wdxx6nVV3l7Mllh0qDrgR9xUPhXz1qtY4Epd2fcjieCn9QlQ+i
	 wWetmvw/K8JzFI4J8pyEhRstA88ZtADdfM/SgLLIQLlp9sp5sLYImKssvE2lrCx0/7KEn
	 rA0STIW2ioJx32p7EMiMcTGcVbFBL8RgJRwDggADjR7QMs/Sub0Quu+vIXOCXgI3aJ4gV
	 CcJdU2+TVr3NasTqqAwX7ZTenyaZfuwsHwkwQ9BcOvhfdHMO0Z/kU+psv4Bc1uVQ8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7A1ySvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532EE606A31D
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 15:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7A1ySvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63431F01562;
	Fri, 11 Dec 2026 15:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002865;
	bh=2656b2zcfaM9A9WvTdSPEcwUDykPN/9vwchT/GLZjDA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q7A1ySvt+HT2N2k47CLZPRFVmoelWSmUw3MczJFvM8hoEOBGEngFG0bBAJQMRoHG7
	 k04bZgicO+rGNyk7j8pIEzAQ6LsphWuqFuvgwkghJCQl1NTGrHW5IswFMclIl5L94C
	 RXcW1V/fRQ0kmsjt9A/6t7vTc6NNW/c+IAnCB4Eqp20O11DvcucyaDCSiTBs5uV/hT
	 KfUHyAfBN411k+Ih/xQIBisMiC/NEK+Io+XDp8whfux5+V8cUtO0hvd1klrIRt0UDP
	 ifXQm30XX48QAaV0ZfD/1iw6muB9toE+Z46piFVuhE1VSrUXqLZ4clnSXdlVL9D3eo
	 fUhIGGW1V1nBg==
Message-ID: <sashiko-outbox-263818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: Add MStar
 MSC313
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 15:27:43 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211151247.1591=
079-1-angelo.compagnucci@gmail.com
