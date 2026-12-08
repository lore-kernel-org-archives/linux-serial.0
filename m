Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744838;
	b=NNLeo1bUIUSALWaV2cfuWzDHp5MxyzAAKn4+FehtTnOY8BMGKWkzs0rsJDnYJ/wdL+MK
	 wXCQM75MDlCs3pO0EJl6GdrtB+aoFtbZLs47nTBJvPWI2pb98TE6vTiyVoa4Qjt2u79bw
	 iUH+kwwQ2jL2nEeC00t4pFFk/APjBKzD/J/XMkAMlP270PpTAQR6Y+OW03+oqMRiRMfWN
	 1clggdQMgkwRb2+qRpzNyXpByYmjXbmOXcIunKWCVw09w+hM7Iz4WXhYWTjEKjRJn3QZ8
	 LpU7lTK7ojvcs7++Nkvc+tB/qdckPRP4RiMMrNZ2byrc8nvMt+XDTwy3YU5UVIomRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744838;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=+gTLOUMD4vFCoPQsPD8++1EkhcZcZCXZFC49ob7kmM4=;
	b=PxGMq3GDtf1853qTL/SwbF/z9clh3p6pOZS47IHmxtlYrE3kNadTaOLqS51FpRDsPure
	 qX3/TsAMpXov5TJ/7RnxI/vdGdYOoUJPlRoems8Dp+cFfGwpHRWxE8HbabvX+FMWL1ns+
	 Mji1wMODESKzrXZhOg5iZluCwDCUPKZgHUid+peaMt4S4elVjmizXdA7GgFXWhuuI3b8J
	 M72qVbXZ/Xl1++nAAgaIlyMBhBLD1oIQ7rRUp3QcP6JJGQkVE8yvh2TyIYXsUZl54XFjB
	 oc+XHPStl9gqmm+Di/veU4P1zyuG4l30DYPa1ahjYMhin0erce7/sKJPbZq/zS6oYeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2Dgm6zpZ;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EB0606A335
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 15:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65EB0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2Dgm6zpZ
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id ab1mxKHI2X1kwaxPSxpWVY; Tue, 08 Dec 2026 15:47:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axPQxe4Zu4QrnaxPRxifcu; Tue, 08 Dec 2026 15:47:17 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b182686
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=Y6OplDO7Kq8FKKKRV2cA:9 a=CjuIK1q_8ugA:10 a=qW1m-ESewj4A:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+gTLOUMD4vFCoPQsPD8++1EkhcZcZCXZFC49ob7kmM4=; b=2Dgm6zpZhPY7nJaUdNS+Bc0yAD
	O6UHguhBAKy2HYSGyELoecJnwwG4eXTTDtZpHDMrK480ztPHqJvxQfqkNLbC7zbnEfGm/qyw4J0l0
	/SyljmzUJ7uyyluhS9NcTkWlFIKmHGmik1JXjfH+KWEI730iGpPCWaAS8vjn4A8air8cBgQU1WyBJ
	B/Ji2ikefwb3Kzscz+zOTZpvAhz0MUwO709MGFQesD6jPf02jlDB9m37oF17a5lULrt0bQ9AS3MlA
	J7h1Nsu5sP1Td/lQZGwQebzxpqohsDFIdhnFsE0jVgYgiIQQaFjlGUq6R7d4ikiazrj4qyr4UN4MV
	tzTMkiOA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54764 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxPP-000000005XT-3NCx;
	Tue, 08 Dec 2026 21:17:15 +0530
Date: Tue, 8 Dec 2026 07:47:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
Message-ID: <7ea17d60-af22-4265-a471-3527e2d6a7ec@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxPP-000000005XT-3NCx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54764
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 89
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfINF4kBu0EO6tSs3BvT9DtpNR7MPDO/RWQ8vIM2cY+wO/qg8rSQ3By684w9UXYa+GLSXXkfFTLyIAdYFuVzZsQlB69vBaLaIqcx5tbbdaR/IhAMF2yrS
 GizW7MR+ugXNHOZZkPLQ6cLW3m2x81uSQPhXNITNLBo38keXxU+T9Hcspt7NrFx0STVD16WDbDCQ3GthS/FDBLVTsYHxi2uPUiDOtMgF3kirBVqblkIWfriU

On Thu, Nov 26, 2026 at 02:39:59PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add support for mt6768 watchdog, which provides 12 software resets.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Applied.

Thanks,
Guenter
