Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801071;
	b=uVqlFLwTBoSz6C8+53kxNAWrOLR47VjPy21f3jD/SwdIAGAXpawdvAINMkhbzG9DW73x
	 G63h6MIxdYyVvKB/kkOc3s9ZPawErUjjldDQ4NNxXWPVC3mar4leQmWNneTqG3JjIdVMN
	 goccxUtVcfZof4p4g87wt5Jap0HRvsHUCbsvcbSoLwTBPx2x8zqq/YQ4GL6Zkc7w+cfHw
	 KOQFblH6F63EvL1aT2P6jql+C3gmjCaazMiKO9vErqbUMGQAPfyN/rzPbUWR93TKcyWJ0
	 pj6QiO4YyLq59ab3W4x+eNR2LM/6D+vglCjM3GZr5IL+CHWMLyM7OxOZAyzWmFfUvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801071;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=;
	b=qTqngcQhUTOJxfRfZu5eejDCwe/4Z1o0CKTxSjCUq/XR9S9n334StNhGcSYfMsmAfuBZ
	 g1R8DawoswdC3/4vonqQ1lqn/yiXaKIQ9QApnhYfc2YSIvt/nBvl2uQa3Veu6cnfIw13E
	 IgB7bMcvOvLHMT1oj6SVok2m5Ahy8kFO+MVArl9UpjyXYrq5tYZiUHhwx4HaDP2Wv+d3e
	 NPpF1lx6vLjnQO+83oiIdd4xwcW1Szo1cGcVeImACG2YnTEeBjM4NlqAbgyKKacnuETtS
	 rXU9l9DOgmagvWlAhe8pL/DbEOln+LlVaL6D8wXz2IffmKPN8O/v4xGkdFM71LfW1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QUCKt2vp;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA0A606A683;
	Fri,  1 Jan 2027 10:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA0A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QUCKt2vp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798801069; x=1799060269;
	bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QUCKt2vp/ocG6u++7pWJWlzUZJBUQgOidD8lVMKiuRdlUyHkEynSyQfQIQAi9zyAW
	 DSCi/yeD0kUDD0KzGlbxlB0Cwl9vHmtxh7MOvXpgKquNWmyNYqOtM8Pqs17JtCJ5nQ
	 fDLXhUqh2DIFeadlKAbBhVh3PrSEpAW8BaoAjPpwEKe5C/NchLE9V46PNtgXKUYURN
	 j9yzYrKLL8iwJJPMjIQNc1oGkPn4Iak7OrdMvhS/2sfJAYVNvFc6jqpfXPOkVLHyLn
	 nrghYRzz+W3J9gLMG+VN97Hw+bceRXMjNpxctp9cadIu0Eh6d/uli4O4RzPlgBFVXP
	 RO3XGqv9iF1NA==
Date: Fri, 01 Jan 2027 10:57:47 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Message-ID: <JHX4SUdlNlI58Z3aL4LT9gdmLyCl9W0gs93TJbKz2cceQEEGhThGr9iHPQ-Nq2WaL7-qYWZxomPzLXAJD1c9KYgPZn6USlliLgBnA_DXG7w=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 58fa6a68f6a7f7b95321f62da7e1afc52bf18638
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
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Document the MT6763 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.

Nit: dt-bindings are supposed to not depend on the OS/bootloader. If you
have to send v2, it might be better to rephrase the commit message.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
