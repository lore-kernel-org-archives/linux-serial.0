Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884434;
	b=TJKjGvezzI1pj9L+U4ZtF6OWqGUKc1VWbPl/l7fxvNCcat1Im3b/9mRW3z4DGJB7TXKZ
	 kNvjxOQIuexlb6Xg+NnxbqJzxTnTdGDU+is63QRh87IHpiCu5OYI+bQXnKJE8bciepqqz
	 SadKgerMOZ+DXWtjQiUhxOguaUS5myWNjS6krCNl1RxorzgjVN4XhId23gjcjVdbwPfk2
	 UgwzIi0IJ2Vs6Z4uSfVl90i/FD5Rc75Vc/qVqW8L/4KPQkqt+hK2kxQBjhk5cFvspwTWn
	 Iqeat/moQgcvMxsiXNIhOzm9CZ39DcxA3zl8NlpaAfNU4m2dDlldW51KzUoMCeXjYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+MDgbZPyecOgKCmXUd3Kpi80/4BKnl7q4rHbgI9P0+Q=;
	b=XNBClzlCwQ8P17UlYxvbtJkxRPoWESyoI5HQuMfJ9PKdLkZk65I0ChK9olcCbtvzEe1A
	 CITbLdS+NrLWCbvVTRf7i8rtTfZ9hEUj+haf9xW1dVHipMKUWDxRGkOFx7xKgF1Ql2A9g
	 xkzjQJZhW8IO6G14BUZvTfOnEvOHaTVGPY3b2KxnUvsodFxhQxYx/BIlzrYV0ZMKeAYpJ
	 Jd5oP07ngZ4XRvABwNF0hzJcKt/0o5PCc87xcKpUUTu/xN5sqeck55ConN/Q7IMQoB06C
	 I6g6Lsj2/WsmVWoCCsJxpytgvy31VlSWsfjIhdo/i1x1T4laJnVuw+IDSHKpAzfKrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZfBwqlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690AF606A31F;
	Sat,  2 Jan 2027 10:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZfBwqlb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8D21F000C4;
	Sat,  2 Jan 2027 10:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884434;
	bh=+MDgbZPyecOgKCmXUd3Kpi80/4BKnl7q4rHbgI9P0+Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FZfBwqlbxbf3eq/GvUf39WPpv2qOZB0HA++PRD6hcZSIn9v1BGdXwTbJbiFW+TGag
	 ROtVC2eKCpYCwSE0MRzmR+FjGjo7MPgvhXHJ0IIV9e2kLbpjb1OdLSGb0N7nc0R5z1
	 hltCHP6xosE2ZsMqZjqmc3sCM7edw8OLDDS+4RCVmRRVPpfwq4nAWJV3ttgTq0tCnl
	 2XwGD915PmbYd5xIL+zuofVZVkGJ+gGqSQHr8YaG2qM09FYy8VgebRxCkyUE3MtQSV
	 hUszlpQX1NOJq0IRhJe1bVWonwifewE0lj4BDjEtJfqKW1AZPImoKklE+oHztQKRhw
	 PFwSMp9oWCv9g==
Date: Sat, 2 Jan 2027 11:07:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Igor Belwon <igor.belwon@mentallysanemainliners.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: serial: mediatek: Add MT6878 UART
Message-ID: <20270102-maroon-uakari-of-wholeness-beafe2@quoll>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
 <20261231-mt6878-initial-v1-2-6f23e4566dd1@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6878-initial-v1-2-6f23e4566dd1@erikinkinen.fi>

On Fri, Jan 01, 2027 at 01:55:45AM +0200, Erik Inkinen wrote:
> Document the MT6878 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.

Please organize your work in proper patchsets targetting same
subsystems. I just went through one set combining multiple different
subsystems at once and then I found you IMMEDIATELY sent another such.

Not reviewing anything here, combine patches and/or organize them
properly.

Best regards,
Krzysztof

