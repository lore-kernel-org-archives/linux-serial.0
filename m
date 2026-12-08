Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741392;
	b=mmY/4ZVXosp4XBLpzJZpjrrOvrtwOFEUidiygSOXsB1adp9oAEGoNGm91g/1kS7hLDts
	 QasV5Uuf6Dou8bSboUhhCzd4a2yaURstVyieo/HLLWp4UXnrq1cy7ph5Fh8u83sfEmIR2
	 g0y0Vj+E4xAUGtCmIqtv8szyY/vVtLqI+EQdKVMm0lbkNlkHuFarTo2wdrnE2C3HpjA00
	 oxXYEDBjMLdJ+5uOgw9FHdu/KesPmRZOIGKyuI7L4o1kRw7/fVsXimJ+3AVcCcfHp7Nin
	 gYVPkiPCRwFrJ7+dqbFIwzWFBZdgelxtp5Le4hGfO9aHMSXd717v4oytDWt9fzCpR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uKO3gyWJMxfk3gRABPSoqSP5r8T+aL8kssSYbBr0SvA=;
	b=43OdITFRzv4PJIr4eRo5psOo7Ic4wAeBt941cqaa6lCEgK6Z8iJeytaT2XNSYHn2cKAk
	 bh1CE9sV8jpJryCTdPtxjWgIl3Sv8ZI4Yw3S8W15yoCIc2q6uWRbIiyIYzGh4vvLmgey0
	 4yj3xnw3Xt3VzSXKDgeot4ywYUHhuHumEC8gllf6KWPtQ1Qb1PFTPLSIF1HkG6xeRtIuK
	 nWIS4nJQTyfqC8tYRSJ6KXOTwxc9D9vC4u6cIDoXsRjYyzYpIZCjmDqJdSact5rbIHml1
	 LtYpBvnrv9J6mMLSQZzMgign1kqhAYwxqIR8rrIloxGDLVJV35u9d7xPNXj1TBjv5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyoYHbP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A09606A33E;
	Tue,  8 Dec 2026 14:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyoYHbP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D871F00A1D;
	Tue,  8 Dec 2026 14:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741391;
	bh=uKO3gyWJMxfk3gRABPSoqSP5r8T+aL8kssSYbBr0SvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyoYHbP9KloMnesIaz4NQUvIuTlZFDckM9/xAkYs0URuBEwq74dbPTf9qshlWxHLC
	 Tl2UV/GO2AwvE6EDKJdY/+JICF17X2gQ/fEGDsfFo3sYdBazeeKHYevamlcZqaZK3w
	 mUs+/Z80L+2uS8G8IA4wdhn4qsFWd6sigUVN3qsvwelua6w/bY13tj5yN/sz1Ie5Yt
	 PXBRfwKVSBleaW+8c8AJq+U7eDMV/vclXwTLRVSkCxDnnUwvqWK0hwYqIHQbo7sOHS
	 a78D9k439/CtC6N3D9+jS1fe73/kVhEUwF+4oFB/ErXwNn88gD9N3en5smEOA9LyAs
	 pdj3Jc9w5AHxw==
From: Sasha Levin <sashal@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Mark Brown <broonie@kernel.org>,
	ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Date: Tue,  8 Dec 2026 09:49:49 -0500
Message-ID: <20261208144949.2562130-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120839-debunk-ducktail-ce82@gregkh>
References: <axbnubwZEwq3UnyG@sirena.org.uk> <20261207205946.962696-1-sashal@kernel.org> <2026120839-debunk-ducktail-ce82@gregkh>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> So I shoudl apply this to the tty tree, right?  Let me go do that,
> thanks!

Sorry, I should have said: it won't apply to tty, Uwe is right. The
list of device-id includes in scripts/mod only exists in the kbuild
tree. tty still has the mod_devicetable.h catch-all there and builds
fine by itself.

It's only needed once the two trees meet, so it has to be a fixup in
Mark's merge, and a note to Linus in whichever of the two pull requests
goes in second.

-- 
Thanks,
Sasha
