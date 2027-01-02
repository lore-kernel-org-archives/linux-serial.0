Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907425;
	b=bYAaxAXpzmv5aBtBNHW6MjTAjo+FoC3pG3kEQVBk6MS9VMwCBTevsVOOM2nGMO419qlJ
	 wJKOtrkd6HlHk0P8ZX/d1uFTNx5f8L2TPs7u/AGAHPnHHDvyOTrcx1RYTd+AE7DPsSrGx
	 81KE0KrVsdse01cWcrugjV/ayX63awud6jgfgOCaeo8RyZNpKPizEZisRiValuogBHzyY
	 NJSWr4dVReCneBpcpSx7RGw8ne+xlr/wmNE5Bqd0luBbHS9m9g3ZhpCjJz4ekLhodauHZ
	 7io38xE+HLZKNBo7h44zZjb6cqGvqYZX/PjStiafjdFJd+lR0B68rqZzp0fcAwBW9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kP41NaNeLhOjwFjh0u94GPFwSBdm0NxxWY2NyOo9psM=;
	b=fWoMF++k/nlbmiN0y3wDeOlR/yNbJRQqH4WfBJs+v/6VsNbKdCbLKpdkMJG+iyBsCjCY
	 3qoTQxe8V3SkowUqvlpbqT0XZn9twzsmktmVDNeOibd8Kxigowj7Kie0m9dV8LwwAiOlU
	 HbzrL43KvQl4stOfODi2VAk/CHakplIjKBRelMf82ObZ/gu3knBeP5PNJJk4wEYO5Detn
	 Oy6BDJcy7bj29obK84YDLGf5YeQ6a0b8kTqqqtt4LYlKhgYOog2oLQGkhh90L4ln27VSR
	 a022pLSmZpdt1YUI5yzNDBeeBy4MMlGGTMWFKHi5QI3rmiaqhn012p8p+s2AuS3alDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqjPkI5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E88A606A693;
	Sat,  2 Jan 2027 16:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqjPkI5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37BA1F000D8;
	Sat,  2 Jan 2027 16:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907425;
	bh=kP41NaNeLhOjwFjh0u94GPFwSBdm0NxxWY2NyOo9psM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bqjPkI5BX62gyWXNr9DL3yCfv3VbI3zgsYQp+dGZfXyGxt15VETNeu82K42hDfLvF
	 y1pjI8YjmIGIAJrFMjSmynUDzdBY41P1VCEDScng6RFzayqMRdJX5Ik/2gZbYfv7g2
	 O5zSRTZky62p8q5zffQ1+RB/wKFZaLjqUWxZkcEmUakBdbNpXZovOQxU1mixDDM2Sb
	 TaE2IkMH2aP0AMvwi7T1XgByZQ3lT0U+4GfDHKjhAc7pm1me5ne54+96q5rJcJTV/m
	 pgjLDP+lvk+UoX+F4fhIyKD2ojALZvSI7Kbz60JshV//b2fG0Ywvmx/RPLobWy9/kE
	 t6XElrNPiC0Ag==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	jirislaby@kernel.org,
	gregkh@linuxfoundation.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 6.12.y v2] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Sat,  2 Jan 2027 11:30:03 -0500
Message-ID: <2027-01-01-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.620-1-liu1298662399@gmail.com>
References: <20270101074558.620-1-liu1298662399@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
