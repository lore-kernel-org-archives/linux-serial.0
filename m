Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710531;
	b=r/jVy4qKu9tTe7xk6gfs/k5AI2xCfW9w6iO+KykEehuX3QIQAWmtz+K/9aT7BFn4J5ty
	 nMhEabuEmVQLGN9XlnL/1e7JGesZmUvmjvSD1q39/Xot6wpspbfni0Qf58Ic8OHsLMukR
	 +Qyh9cXqEI7HI78Ri0pPP/1ZLEFRHvf/EhJkTbaShu5XJwrtb2MkcL93fVolpQn4kaFjZ
	 OrW+Gy4PFsxyyx0U5eyPCQ7bHFrOhy9o6hxbEZmDQxe9IhXGQra18OVSoKYDzU0nKM36i
	 tQzzctHVSUofsjfJt+vanTw0kUBdCZHSyXyG+ZDvOPfnkkekfTJ3izUSN/c6zzUfDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v8QHsxh3Pas8Ast5qa8LAJGVQoZkM2p7UVk3HoCBxDw=;
	b=42PgxCmvNCxLAAybzuXU14ZOMDXJzWbKk22c41sY6vX4Hl8kyOzT8Oal32ho/bNiVxbK
	 znhO8dWYQvsfjxZlkSMTMYwx0/prs1R/NGNDCkF645B/D1Zj8p3YhaWND7q8uy0UCSUwF
	 wYFu1SrHmMZwtJGCGu6yw+7LmRUXaHSXiFh37NuhlkNdrqhQqGm3X0CKazp23G2UfDZM3
	 qyN6/SaG2BdXyFVrYEBD/QS91syJon159hjAB8gF7bODslN6cX5jvnkjQjBI2A1ewJktb
	 cqudHS6UAjqRNGTjAYkr2N7I4379CMP1enEKcTeizkQqWaHT5D2o5593ueZFgMsBo+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FFA606A33E
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FFA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-56d3169ad31so63241b6e.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 22:15:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710530; x=1797315330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8QHsxh3Pas8Ast5qa8LAJGVQoZkM2p7UVk3HoCBxDw=;
        b=RqjBSVptLOlMMas3i2gUxeXgpqLg8jgMowXM0+c6zQOFerk68hNeYfe/Xotzl3pqsG
         ZbLOzn7JrUnyTVR/OOr6MNqKR5r8LQmxrA7CMm2Dvrwr2sRS6TKWInRvEdROtItNmVry
         Xxva+cJsYCEzcCX3qaoPCvIgJL4NR9Y978YPzqUOkn8wyo3Bvsaw2fKgUELfTXRH8Wda
         ryT71jD/DJz1JbViYn4U5+GXJErrRbrie8IU9M4jTGO/xy7vAz6ZMKPkSR+EsZHvZ5xs
         tJ7U1QoKeosYJdQ4PeEWKIkTPxU1XPlttVZaatHN8s+oHGKpSQHPsESWlSZf1ceZ7IZ9
         SzZg==
X-Gm-Message-State: APuU4Z8L8mXqZqW4p+IUXE+5VnYJEZ7Z15/N9D/Fn3BCCxNZrEpgvfTj
	7Uh7LSzXkSAwHr9clfZpOMwEUDO7tSbXJ/7OFmef5I2M4gQut59VjJdI
X-Gm-Gg: AZFdTZdTKoZYdFtY3JY9UjyW8B4r96xeSPzHIm4DGUYWuYAIgss7mI1Wmrbmy3Tk5m3
	xzInEEb2zcittwkpOVBhtMwNhozvXOXxLXhnhz5jVG2pYlO0kwiyxIzspanobfQMiR+HC7zobPK
	4Mc60nt2RB6Jx5h7qR8UixuSmxV0gCC2E3JUKqLzfMqHs5UVfqHSx818EwPqCMWrrTdvd7TLjCt
	FhrVeEGM0kp/jgXPPPx2o63LjDWanVJ2etZkhEN66yRluua2PisQj3qiUbf9FYB6rtwSegCI+Vd
	wWV7vLOB7ncJVXLY7SJ9SZ5yJPTtK4BVAJaoGLXbheUPmUw6qMXY6EqniiYWkHNwjL82c04q864
	SyZltoVmvO660e7QYBHq/6AJgx3jt31YVwnneR9bAr3u+HNJoyDUcvSY/MJs2nx7jFYrBURezmR
	1OHsvUI4sRkfAZ05cYAcZvpPaK+p4OLni1O8ip1t7LdA/4rxPn1uZ2Qg8gj4q3Gpx3R5WHg8PF3
	bfft7V4GbxFezCqyc2CDiZMeXuDSA9IGMfxv2ZUD/Vrle5GnAYMGgZ7sXVzgoS+GaIbPlcYPbFA
	mmguWWfvX+JgXI8lCljuQRYBNg==
X-Received: by 2002:a05:6870:961d:b0:4a7:1685:49f0 with SMTP id 586e51a60fabf-4e3d5d34a21mr10736622fac.11.1796710530494;
        Mon, 07 Dec 2026 22:15:30 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c1443901sm9152236fac.14.2026.12.07.22.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:15:30 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] serial: 8250_pci: don't re-enable an enabled device on resume
Date: Tue,  8 Dec 2026 00:15:29 -0600
Message-ID: <20261208061529.1263976-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-c3-n108-v1-1-d48f8da5894e@illinois.edu>
References: <20261112-c3-n108-v1-1-d48f8da5894e@illinois.edu>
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

Hi Greg, Jiri,

Gentle ping on this patch. It still applies to tty-next.

Thanks,
Weidong
