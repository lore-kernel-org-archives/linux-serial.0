Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268794;
	b=C0WQTOjxLzmWDp6dhwxLjHeQw9UV4DEFXDPZSsd5gub6WNt8vbRlU7Sm9IfmwBOccnHc
	 Bvcv9wLqu62sBNRa3KDj1NZZ4ig/nHbZBeRyNOhLfovSgo6MGIKyzwiJGAvtIOjvzjNLY
	 PYKTcCBYn8KIta+qC7Y5CR1okevdxGfuYxQlunhrJ4L3/1cra/9zUUrgY/52iMp4EKXtc
	 OuV4fg1GKVfSuJBDr1Rm0ucWdcBSIbS8G6nBb+6q+OSbVaytA2ZYdvFtx4F4hP3YAWigc
	 R7E5jcuf0zuL9v5lqhWrbYAzefgqbRLX7VPzwmih4Qd5N+hvsPX3FpUqI+H3AmfHgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268794;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HfBTC7JrX0EBehEh0vmO9aHRH6M7pgBHATua6EhZMaI=;
	b=THggyuPF2IH7gZKPXpav9TautMn2k9kaXDWLMOr9HFKjZ06LYjsUL4tZ+Mb/wIV/PYzp
	 1NUbmdgB55DVQcxO8YAgRH7LEIFFTGFmkAoyvJEWYAIIT2yzotSVb+g7pBmQKteV8lCAR
	 tyVSLelCkFkq/RMmKLTLPsnuPBN42yffUGxj58KI4MY2qpp0XD0eYuuSYPWrPXPHnFpMO
	 spvxFNR1vlyVSUGhZIw+2MaJDZuIti+6ykBy4Qex+Z0dMJPv4+yE40gPkA1IW70U3/jcH
	 SLtfUr5cVcuhlpyNOs6SP86lRUFhbm8uio1BNSySkdrbzJd6OnlOYnPRmEIEf1u/BLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38932606A31D
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 17:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38932606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f22a8515eso297476285a.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:19:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268793; x=1797873593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HfBTC7JrX0EBehEh0vmO9aHRH6M7pgBHATua6EhZMaI=;
        b=nzNIm4U7Au1DQIEujI/y5tFgY/KmtmFtf5FCbqHPV369dGPLWrem2xe2ptmm8Yv4yq
         n/LVUXxlh2J1MtQmwHbdmQzessdnp23tUak7Zrj6/gWgVZAs0emi/SV4MUzZffTFqWsy
         kg5nNcx00TGfnjMWjhb21qcdzLL9L+OfaN9olwZJ79emPl9nvs2ySqlb2mclkCcXTKAn
         vprLYZFyzF5oAG9IeGeijiou9aVxc30gsDDvVXAhPEKF5dms4O54duJonxGnqHHOujmh
         OcPBBvRM4+fiO904v26GyCMjsebW9fNE9Olsefz431xkB+R6qdzNzafjGNs9hzVeMGm8
         lHvw==
X-Forwarded-Encrypted: i=1; AL+hErH30QIUvbF7phP5yR+kkpUOcAlckH3vU/yUp8a59QxiWT8HpTQ03rjjHYg4Tu+9q7Q91z91UwYKGD39EHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iWtAhVZAAZsyHiwuR0j2LRhYkKahAjP37+d5ckBn0RUIT5fvK
	BxhQuMi3vN62elxLMObUttX3/DvACIS0TYRJeUYn+8NO/QUDT+CpL4Ls
X-Gm-Gg: AZFdTZcoNo7chaArGVptLtqrecIHU0m2hUwz9WvsSqvErs5qIclYiHQF9gI/uY+q3we
	DwLNem9BsWRN3XVqFCksdILcem3IziiHrchj+dIjsyxyMkL7k/+cySnoToQloXY0Mc9/d7GGU5o
	304GvEOK7fzDY0TyjuTcepAcb4+4Xal65CocrIrregKX+gy/Q5VK2gtXj4MMz5XBc+7l7NzwsMv
	7IsE7LjWwv8QCi+nbnOIPwHMXVDiVHJL+vKF6nbbfx8L48NNqBtX65gojiFwZKKD2WbRxbdKvdn
	i2owumwQ8wO0HEbDZqr6eGlWqB17KypiIDJJ8gwa/e3Aa0dXIsGgPwC9+O+Oq6ztHw9nRE0dDyL
	uAX2R35NfnmurO5xZ0+D1iwS5ARCG5nYpQljt4Byfl3tkIFAjtaiQyIt6Cnmtlu4pdmBiDIKvU/
	zlz4NDO3GbWfr/TbLB9Uderds7sDyH/weX0VrBRw+26h8rA0tHW0HQ9pnqQ56+67Erv2NuCp/iV
	AqFhCmPMttFzlsEfZJChVfRPgIdIoqdscIIJZFKMQgbQ9hFg7RoLX37JuaDVqrsbX7OqIiL4GWV
	0f0hV9ckf26ddaL1f0otM5dbUTWy8PBI9Ay6vJwgWfzuqcX5Nf2AoqPTlATUwSzhp64ioZTg6Of
	MG9OBfxuhgvM22mVK2VGVAq4hBwfM6PFAH5lAZCIJyHlL5MNCcgWz
X-Received: by 2002:a05:620a:414d:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94afdeded8emr1389941985a.71.1797268792994;
        Mon, 14 Dec 2026 09:19:52 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27327115sm447731885a.24.2026.12.14.09.19.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 09:19:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 12:19:51 -0500
Message-ID: <20261214171951.84166-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026121420-ice-parcel-6020@gregkh>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local> <20261214093152.59086-1-joseph@telaak.dev> <2026121420-ice-parcel-6020@gregkh>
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

On Mon, Dec 14, 2026 at 05:53:37PM +0100, Greg Kroah-Hartman wrote:
> You can't hang platform devices off of a pci device, sorry.  Please fix
> the firmware to be sane.

Got it. This is a weird embedded box and the vendor firmware doesn't
describe anything hanging off the UARTs, so I put them in DT and that's
why they're polled. I'll go about it a different way. Please drop this
patch.

--
Joseph
