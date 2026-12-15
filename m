Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316533;
	b=JiOXPHMHXHRse45Y5ciL5/ndudGk6GW3cZR2zVFVKMetGGkN05QPE5QIJ+l5kEEkfMhs
	 OVv7CshnpBFz3vYLQdi1VYC2eTgdJPvm8XVbssIP8ClKcdcUhdcK5z/7wO9EmZlm9OPuv
	 35JmUHPPrf5vSfC1/6S0FVrGdTvgf9vkg8XQOKJPCog7FmcyQUoXXoek4II2Tr3P1oP8M
	 lam5HoWZUl2stFAQRG4gkiRsBEgl2HgFoenENNhdfPq4JNveX8zW5dV7yewWC+5WDg78G
	 MOeHVWGq7pOWsRmAVIBwDQKutBt4SF6ZCOVLSXK+5ISFF3rdriwNzuEr8Wps3i+2Zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EVHzCJrIFbvURn2QfFh33T53L0qw4SGZspasRyX5A+E=;
	b=uAPtcocazf+dHyoFECAtKPB3sDEzAmftrJDYDVwZn4Wu67G4K8x57mZGgkqMEgzjA9Sn
	 H1RyCvFcUrSrVfY7uCdiHy5vShR+6ACQP4Z+AytpVUhgvxfb3DMRXwZvG45UIjoLntT3K
	 axjfrRGZUEG3XW4FKrn69iFeZGCXhfZ2oV5cnd9b/VJ3kA5I08rGGFzmFe4b13cMYmoY4
	 B9okQ2pBhuP3n9CardtIzi2YM0r/OeTR95GTVWsAZhgM+mwuPwcWc+BgFhJ7h1kLG8Rb6
	 LmYYpydkHf5AP4kLTLEp9BNVPPgOf+r7O4NNQ5RKd0OfqeioVT1/v5P07251bOjOftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bw7yZAGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11F9606A321
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 06:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bw7yZAGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FCA11F00936;
	Tue, 15 Dec 2026 06:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316532;
	bh=EVHzCJrIFbvURn2QfFh33T53L0qw4SGZspasRyX5A+E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bw7yZAGu3/jjUm9w4PIbiLbaySdTdcUBrnX52NFQkvnxFXlLgDY0K8HfptSV1kA27
	 5kHesc7qvIYvBcDqduZ+sl31HmQOmH09MkPEKnK71B7a5ePJu4nCyfloGgYl/QxMbj
	 BZ04GSr6KF4dxUouGJ2D18ZZF+iLvTjuFpNONrgr1j2LCh+3n5yDOUUJHGw30s7Ngt
	 2GLkV+pQEVDPe7+UeIsXqarJOuHgQZReGOlzDGEV6CmYudWbZfqwG9dLccser3bdJX
	 9DW4wvXy1NJUHmG5MeXw2mSAO+az0r+XfgWt+LbE9fybisSK5hI+FrpUZXilnJTda9
	 SgJmw1/2ff9gA==
Message-ID: <sashiko-outbox-270067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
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
Date: Tue, 15 Dec 2026 06:35:31 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 5, and 6: no issues found.
- Patch 2 ("tty: turn the line discipline read op into a read_iter"): 2
  potential issues (1 High, 1 Medium)
- Patch 3 ("tty: honor IOCB_NOWAIT like O_NONBLOCK on read and w..."): 7
  potential issues (7 Medium)
- Patch 4 ("tty: set FMODE_NOWAIT on tty files"): 5 potential issues (5
  Medium)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-tty=
-v3-0-cdb54db6d94f@kernel.dk
