Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744796;
	b=RaRjAd2qAnDRz82sJEuB3C2ZiJEcd9wx5CM05SuDD73ARreqzFhuj+2FmB02YSTcaDlK
	 xk+lxDXHZpnGXGzzLiGnxCKa2OJRky1mZOaVArmhvvFYhHNov1OvXcTShE/H0PklGGsFb
	 krsZfqxrh9MS2+VI3HzUeT4gAoP7CXfCdN0jJcN2F8oY2Cp2F2rCJs0YZTAiutYBoB0Th
	 UK3X8QiNVx+ayALGfnQz+6cJ8BhB0A9JZaYJEC83MEtIRZS2He5YQ4DJ03Wi6y0CcMjpM
	 Hffqieo6MwJHEYJN1wtAykBWyd/tJcR2dAgE1kQ9dUe3SUrzAe4wJiQiS/wLGj6FxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744796;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=;
	b=yYXEmebn63SaKwvoJkJxvG9FJAKGD+vK6tNDgObQ4f/9tDaQOXE0GdI57v3gmfkrmN75
	 RvmONKyXnVnmQ/ej+cVH53BtTKkk5rsT8Nur+mXzUHRM+P8BS/1iTr9XiE62t70nu9YvY
	 N4dji5BLA603wpihN4l719cHenHrbziA/K0iOMWg3/Rnd8bgNW0FRFUG+JlL/4w+nDu7g
	 eNZK5pTuDZ1iRO5XWxLODLA07Vo8Npw0Okfexedk8OS/wobOdhI+wXbr0V0dAIPlNq4m+
	 u22w0VenN7FiUdYKgTINH9PvrAUQJxFPUn5xYwWxFIWv5ZKn+8NqQI+orq9iKOAAKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C0C606A68E
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 15:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C0C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id aty9xBnHf4vCDaxOlxF4NC; Tue, 08 Dec 2026 15:46:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axOkxe3Gm4QrnaxOlxiePy; Tue, 08 Dec 2026 15:46:35 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b18265b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=; b=vxpg9aMtSYXoNz/zIFXX/qFpEF
	PRbGCgApk1hcPkaWQi++1CJPPagsw3YNaWLtMFhP0HjfzkgewARR2ITv1LpFWDhLFt95S8ikXM9qH
	oL7YvVyCCQQzXD3jh+jOy4GTND2lFlF/Veps/N2QXGz0p4+QjLaOGbirKKbc9FOtXEeyUSHEHli9d
	ajL5F4Ufwzg4q/FczimTCJF1bday52mM1p372W6Mu/NxQn7s84Ou/gEoQXWcAvgmDvJv10/8HSGO1
	m5FhxxHvQljnuJcfg2Fo1EfF+xZLYDVaVgiYJarIaQwXaG6a/UHAYHSzhebP9m6aX2gTqrGS9vVYz
	bkiKWL7Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxOh-000000005BQ-11Vq;
	Tue, 08 Dec 2026 21:16:31 +0530
Date: Tue, 8 Dec 2026 07:46:30 -0800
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
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <e7b251bc-dd3f-4902-9026-04192e7e10ee@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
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
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxOh-000000005BQ-11Vq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 68
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFLL1pCe5TI4FlwDQYGNjR1eosnGPcbFENpCZvZkWVD0l1SePmMFIwFZ/FqKc2KH26rRPO1pGwgr63hSWXCff/MDsjvaV7O4jKBCjVVZA/P8RqHlWZG9
 FaZMk7Y8dGvGtubr9M0dfeKGISoBATxG+Q9/AWJreMu3KecC44/0jbzyVFg1fmoHOjVx+f/Cfvk9tXG3fID+fDeVPb9/bQ39rV1Yt8VRokMX8LwYZIANXxhP

On Thu, Nov 26, 2026 at 02:39:56PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
