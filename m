Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384899;
	b=IiGCDC1xfXip0vUqC7MpYkO45594dXimtF3C3k859rxkx6ozcau8qlPJEYR1p6c/4XN4
	 5+eXv+UPVs9dLs3sV7Yk0QzlL/xPGMdh6yvQwjRbiJSFT1m7QSyVveCbW5Vxbc2VpnM5j
	 FFyqecJhf5SdCtwt0ETIuYOu0N5typVvZw9LiiwZKv02kTxqX4vTAxH/czTmI44n7Hvwl
	 treTo1wdSmf2PychB2mk/HMDRQ6GdkvYOWMmtNT1JGzlU6mXVj46ocLOZ0zzJtodGHMNH
	 eMxrTXPkHLVSzuXNzPTqx3D23P7lyrU99IbfpteO0LdH0QAnew5+0iPxlgVplM6dnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FzbxSMGy27/imL3Dzv04NZFciXmdUEa6rujFX2IUQjE=;
	b=pfKd3si9mw7LsHEjS1mjMz3gIozCpC7qi/pUPVlgWB0jaQV5HhIFqWQRKMYnIwS1L6/4
	 akfTJJtJeUkS3kdtD5HTXJFDdCRy9QpV6COPMo25AirIGaSIFStQIyqiGLNZQLH/Fnc8v
	 dRzjdbAylk3W40esWXmxk5aTuQ5iNDlh9b+7pRsZ7s4i7H71UStIFkAewr94Fl9mto5DY
	 W8kGQMPi/QkhQ1vtxrrCplkPPqt+/n1S9KHRr5uOH+0H71UzZQUL+oUfbuleMqf6sorRs
	 twwfOrRB5mmRoF8kdVWD6f8vuB7+t9jqTrF/QMTT8QYZZlgCOf25inz5QVkn+dgGPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWbOoC+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF3D606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWbOoC+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8B51F00936;
	Wed, 16 Dec 2026 01:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384899;
	bh=FzbxSMGy27/imL3Dzv04NZFciXmdUEa6rujFX2IUQjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lWbOoC+IwiX6cqIyij79ox+sRo8vOJzAFIPeKQ+s0k/DGDQQH8INHAnHX/CHnZsAR
	 UVmbHKLh9qdVqbjKK0oIr17K6ez6ruSQl7F6nZuBpjpb9Jv1szkcPa8tshgGQEkAZM
	 uosBmsCBGL4eQKWBHUq1eJb095gWqpIXsyPbwGXJ0Tl92zsFcx1GAhq2ZiH1SUGNS1
	 SEH8v5jfbUoLZsyY56NnQz2rSEU3rARyUOIAcf0D5i8TijpYGIpjlHZj3ufXdttxr4
	 7LDYS7fOjqRPKrWtakM2wOCYJnZWV22d4f/YMluxNbzAboqgVPCpEQ2G1Na9/3pp/o
	 e3JnAf3lYZm+g==
Message-ID: <sashiko-outbox-271796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/20] clk: send abort notifications when a parent
 change is vetoed
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
Date: Wed, 16 Dec 2026 01:34:58 +0000

Sashiko has finished reviewing this 20-patch series:

- Patches 1-9, 12-14, and 16-20: no issues found.
- Patch 10 ("clk: mediatek: Restore the bypassed mux parent only..."): 1
  potential issue (1 Low)
- Patch 11 ("i2c: cadence: Restore dividers only for a prepared c..."):
  2 potential issues (2 Medium)
- Patch 15 ("notifier: Add an SRCU call for events that cannot be..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 10, 11,
and 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-clk=
-parent-abort-v1-v4-0-fbef37de800e@gmail.com
