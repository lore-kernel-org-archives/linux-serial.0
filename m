Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576952;
	b=jWvkseyv/HA6tEdSU9+ulxWQftNnBqsV70z+nBSlZuICBurTHnRpNhgRiK2yLjbdD7sc
	 54jia1YszUPnqlHf425oyEo4LCnS8dPwUMxkT2dNM/o9P57lMV7xsGnRiKqxw4OcuN3ZS
	 wL3k2PSywPe04LlEzKrgTjORfrqrTMYWq3Sz2cyFHTC3bWKfVR4eTAkt1Nl0Irzrp20Sj
	 gQMD+4wo9s0oJcSjTMKMYcFOs4d1pJVd/zBQueDFUE7nIguUe9/V0cW7dZshxzr6t81Xa
	 Fjp6xp9NPfP3WtTIu8GQmmYpXffkOh6rHmyVFvjWSRhoyxBAzAK9Na1c2uD4tiEhR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XfObQpniKe9pQyaNLION57X9740ePoKnGO7Vt8I0Ck8=;
	b=l6F9oFoHc9MgeLOsIoJsJ+3Hxx+CJaTd+LYmCJjUzDuBzFTpk0ZoA458u9CYiej3/2Gi
	 QkNNeb/hodquUBN52dt5BBsekWcFzVfBfQwJ/oQ+AO97pfr6MrCc44arn5kNMUeUsXiqz
	 z7Dg1jb6poyfE25jQLGWaVyGXLYa6fHlFkUR9DojYGTS4ZpDOCOt+p9qWKcnv5G7XNzOR
	 QnpFxpJhyAvXAQRkMw/9aE9wUIKEMLiEf2q37Vom/G2V/46IEVLJ4QHK7og3xi/YxIsoJ
	 7SHo6PHvS6B/+Kovn4Zk9JhZ4a/XKcNH/on1gmY9TsA4sIFF8hsicgo3PgFcxWYFH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw933C33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E556F606A32F;
	Fri, 18 Dec 2026 06:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw933C33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2A31F000DA;
	Fri, 18 Dec 2026 06:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576951;
	bh=XfObQpniKe9pQyaNLION57X9740ePoKnGO7Vt8I0Ck8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dw933C33j+DrRwv6QvwVkFZLh3PLa4eL6XB2he7BnOszn/b1DtO2PqoipUpFuV7lh
	 0fRRudw3O1coaidFHm5F2sNSEtAeLoX+xGys17oCbU4cyhdhcC7WPQklyZ3vzvJdUA
	 mipF4voY/b06R8bpAjw/Q0G5j478E6YUoMa471mTTNhCD0KuVkoo1hha8yDv33rWLI
	 CqQrzxVTogcbkatGwt+L0aHQGzGNOlc61AMgZ6svDo9k3p+qk4u8lf2UgjqNQVedZj
	 e5xhbjAlSh8jaDuzvCWytl0Q/WcOme5k+icDzboAR+BRZgd1IpB+uMHs1nzMApxAAf
	 h1Fq9WIZwFbqQ==
Date: Fri, 18 Dec 2026 07:55:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rahul Tanwar <rtanwar@maxlinear.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	linux-serial@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Conor Dooley <conor+dt@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Songjun Wu <songjun.wu@linux.intel.com>, 
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, 
	Dave Hansen <dave.hansen@linux.intel.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Jiri Slaby <jirislaby@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Rob Herring <robh@kernel.org>, x86@kernel.org, 
	linux-kernel@vger.kernel.org, John Crispin <john@phrozen.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH v3 3/7] dt-bindings: timer: intel,ce4100-hpet: Add LGM
 compatible
Message-ID: <20261218-pragmatic-esoteric-oxpecker-98df90@quoll>
References: <cover.1797469863.git.daniel@makrotopia.org>
 <ec03903550cccf9c41d7a82d38eb4253bacab623.1797469863.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ec03903550cccf9c41d7a82d38eb4253bacab623.1797469863.git.daniel@makrotopia.org>


On Thu, 17 Dec 2026 01:46:14 +0000, Daniel Golle wrote:
> The MaxLinear (formerly Intel) Lightning Mountain SoCs have an HPET
> which is programmed like the one of the CE4100. Add a compatible for it,
> which falls back to intel,ce4100-hpet.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> ---
> v3: new patch (Conor Dooley)
> 
>  .../devicetree/bindings/timer/intel,ce4100-hpet.yaml        | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




