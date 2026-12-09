Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847496;
	b=nQcKR3BBfCFOKpNNWtR8jYcL4tuAoZC2iX4NUETp1Fv5Md6NnEQZYUmNKEHZOwpzgmpe
	 aAo2JUMc5O4I59DZ7l3tgiK+rdUA1G7nR3yYK+DuCSt3T/mxn53CG498U+jfqwJEkcdgs
	 PaSl69Q32L6R1LT6lZtSzs2xv7spqAbLttj9ntkUZRT4d4mZasMNZhsiiAo6t36cu26CO
	 a83NCKnRb8CRiDsnjWRAsphykstDzWQiiCOXa31w/tIL0RhNufkpASNFXQYL/2VK7iNYc
	 TwrbW++VHdUO6a/HIQpblJFZ9VjPkn5qQK5Fgp5oKbngMzngcObaFoNjlv6aHPv9WvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FKV3+1wAcnRNzGbEsRuTrDFHjSfNeAOrRnUmZ1kbcKo=;
	b=w6BPU6vxCGJQFjBY6UbFx1BtforH8EIAT9iGXCOOrN0CcsP9XAdLgd4ZpDiT8xQFcX4Q
	 YtEndAeh/3eC0ZKv371qspkg++100ZfSA7xTr0PbIhD6Ovvq+Xp2EvccLHA86xYkw8raV
	 37vXN8urArNngvC1oCAoNK5jzw+D5oTe2HI7m9MNMA8qMhlb91xbzM8Wt2MlGSF3BtAog
	 m1/htRZGNg+WPPfhcoh//6n8CHLbQAX1solr5YvcfRfzPRh9eUH0bPKRfT8XNR5+pMYg6
	 1UxPhunou1+gHEZ59zLnYGd6LUJ3pfnL3AmjXOucb4JG+EUwlXknjMHriWc5P0oHVzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAZBMxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D29C606A31A
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 20:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAZBMxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0473E1F0092B;
	Wed,  9 Dec 2026 20:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847496;
	bh=FKV3+1wAcnRNzGbEsRuTrDFHjSfNeAOrRnUmZ1kbcKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhAZBMxtC1DYqYmyFCQ42IzZ66eztudrr62Q01yr6h2jTe7r8cBtS5YVMtCrOiNNo
	 dTgJVQJNDswl8zAiGZarah6EiADWFOuLvxZ9UPxIn7f8hmiqrcLGwIcnL1MDnZB/zB
	 PnCH6Ur7DV3mBz7b222SV2BagTM6TCub11Ei19I7x7HV7VMHXqUL2yYY/5cU+iiLaH
	 VSneZgcjfA/xmFu2YWMk60ZsC1IqqaJT+Tk6rTSNkIZLL6SInKW3BXNNLVfse3Ep5t
	 dSMWfcG1s5vsd5wtmyjknpdKiNuiZpxdwN3TTY97nsa1495NFPJTLksUJgJdxGRCYe
	 XY66p+ZdgpXTg==
Message-ID: <sashiko-outbox-259603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 00/10] ARM: Add support for Cortina Systems CS75xx
 and Securifi Almond+
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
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
Date: Wed, 09 Dec 2026 20:18:15 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-6, 8, and 9: no issues found.
- Patch 7 ("tty: serial: Add Cortina UART driver"): 5 potential issues
  (4 Medium, 1 Low)
- Patch 10: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cs75xx-pla=
tform-v10-0-157c730d7a41@gmail.com
