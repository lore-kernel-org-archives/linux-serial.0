Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748701;
	b=FhwKM33iSHtQFz+j+hPgQTdiBFxuDed3Ffbpox+w550rXkHqMks0+5ssc7S39G/ayT1H
	 eB4aRjtP5ILHjZ0rd7oN8+JUuJnsV3q2zoh1aa8x0sDQuz0wu9npH+hVYTANNMBU09JtO
	 5mczmvZ0RBYsDgxIsB6Fh4YTdhRClWF+Cr7KUsvUW+JBgyszyVpmJOATnnmqdRKgnmekS
	 3qJjgifTyqFDWDRJxp/CmNd+sdUuJNXojW95bkl0a9BY1hQonlPAwoyk8anSAlD7z7dCS
	 rqx0deoHESsphJNFS7fz1N1BkKkLb0zrzjT8UKsC3okJu7GZnHVYwwWupzyL0eV68fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
	b=ORKj4K3g6G16ybpwwKmQC+XYOwZMQx+JWzGwcjoEhlCLqyNxQeefuLZmRJ4ypbv9wfCS
	 /OxZfeHgKzskjx26t4uexR2dgek2c5WPMhjE2ibmVzgDC/fG7/W+WxuEUEvBp2QBvDq38
	 aDoCj7SK0dSHKhggraMgancqN7SZIbX7F98cLXzWc7pM+5qWrXLWAWXygXvWK3niK1gcZ
	 GNGpcRYCcfNFUL5YUn1RtfPDbAINXXu1DrpdVTHXfbw8pF/omch1cgXezRccOt3Qzc1a9
	 W4fsmYlOXpTjWcbA9moflZDbGJl9tmhN55Ei8J8prCUwDuOoBRNreHiwRDlgHY4Qsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TwMWbrs1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38501606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 16:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38501606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TwMWbrs1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso40466305e9.1
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 08:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796748699; x=1797353499; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=TwMWbrs1VHvL0hOA4U2rACiuJ0Otbt0pk16757SddYPR/Ebb1GqO13fYmJIl753Ouc
         653lXTA+8OCq6rToMR/ZtHISNtTCZ4jCVf8nxUP/Xz6HQpe2wTTcLf8PPJfdtSOKiel5
         wyfhPZbto2xE2eC6LD8aB5fIwktFT9BWeFwFi5ijW337bpfg3fBvKcXsTFf3saM6qd/u
         pAusUTx6MezdCQMEFFdUZY5FDeKp5pcUtN5JZhk3n8jz7NLTOdfR+wwSaLvWgIevyIDv
         lJSbyEXEbbInxKTMjlbr7ys8o+nVMrULiSGKF8Iohe7Kl/rULXcLjpZGJ7ZTFtsmF45S
         1N6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748699; x=1797353499;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtdSyuYvJ6ROIs+Sc4IctNvzaBzyqskbwvu4JenFvpg=;
        b=b5j6lCCHo+Hszxgd6D3nPKTleF8ccKs0LvD82BsQtdoCgyzG9TtDGPrUII5zZAVfRH
         f85fPdM2dilHiNbs4ijevLjV9A4pT8/rnayXLX7DBrT7MAUgChejuCrca53EpYNy4O1Z
         kW8JdN5dGy0nHnxJMDHJXrVVufsTXA1fYmU9q7tGkgZCAvgHk/A8QjJvFOxIc4/zCzuR
         i/ICvDCHZSY6S6BLnhpjNds46NHbrKHCNJ7g5aK1gGNHRwbkK3g97wMnW1IAJXbxvWIQ
         bbDf89tgwbsWxCeyq//XzpFe6aobNlE2uvO/OBppK9J7/co8fbZnKXjcwFmuHQyL7ukl
         6SCQ==
X-Forwarded-Encrypted: i=1; AL+hErFJqWBSB7EyYmPLTzZv2/PH0/QEJcoJAHrIHweEO4YDunMrnSzeTqCzt4YNl4SAar+1k0KmCd2ijJk8CJU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lU/kKRADwD6bTYaV4cZCIJJoRxe92w0AAbaKwBqIBd/4V/Cl9
	0DHu2ifT+QQAVUHHZl/0wL1zylWHtvUP1cHuxWu7ngnP9GqsB+P7ZnyhgJNg+90DrZI=
X-Gm-Gg: AZFdTZdz/8DEnnStPnQ+opy3RsIx1J7989FPnaNlN+UBbh9VjRDrHumbAs0Jyhs3WTv
	8JQAi687GIR00yGs1irYgRmAlz4I2apw1cD5r6SGomuS0ghnvOugmqJlqOLC35UWvKAiaqvqAj/
	4ZQtOYzzhaFDY/8s41JG92ruZT0tjuSddVzGi5b3XAFCguJM8xN6nPqR/IUQpW1hgURQP8cDoEC
	AwIr42bILCLEd790naOAnPmumlbD/2oMoBhMPEOUujuK8MD2GM6HCOwwTQbTcmfHw54D0Wql0E/
	UfgyoAGvIzBJCSWEdRypFazKIx33dbBRNgGq4HClkSMtMtelpUFtFwyHkWPr2EubMI86eIU2C55
	JS6UuzIAi5CMp29Cxrz/szTlmTVSQ3HLz3Tl8at5sRD2aqqLGFJi6hGw/OzmyeNJfaPel1VjSf5
	3o1dwc4zVrzWoE+rPAi7AmQ/dG8nLlI+g3HRWmBTXlC8+XnWO4VAWisoAAN0eP84nw5L5UjPyLX
	5BNLEoFURIuucx6tOj4c0fVMcJDoPSAN+HGKP+3GCH+RqYLuICdNiqJJEDs3cOr4dv7s2nf981m
	YtwHeuMT360gfnUIWy4bBADXlGdAymLOS1eAcAj+fi95iEDrenQ+FyVy5Tr7//bzH25u2hjrEr6
	Oo2L7lIOfktudPbTw10DwNyiDDNsqn2Lfx8/d
X-Received: by 2002:a05:600c:81ca:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bbeb8e0e4bmr276702865e9.27.1796748698651;
        Tue, 08 Dec 2026 08:51:38 -0800 (PST)
Received: from localhost (p200300f65f125a0882cc3d67937a2e2d.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:82cc:3d67:937a:2e2d])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc07c03ab9sm106549585e9.2.2026.12.08.08.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:51:37 -0800 (PST)
Date: Tue, 8 Dec 2026 17:51:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Greg KH <greg@kroah.com>, Mark Brown <broonie@kernel.org>, 
	ChunAn Wu <an.wu@canonical.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axg1EsXcg5uv1Cud@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="v6sx7keswoztbuib"
Content-Disposition: inline
In-Reply-To: <20261208144949.2562130-1-sashal@kernel.org>


--v6sx7keswoztbuib
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > thanks!
>=20
> Sorry, I should have said: it won't apply to tty, Uwe is right. The
> list of device-id includes in scripts/mod only exists in the kbuild
> tree. tty still has the mod_devicetable.h catch-all there and builds
> fine by itself.
>=20
> It's only needed once the two trees meet, so it has to be a fixup in
> Mark's merge, and a note to Linus in whichever of the two pull requests
> goes in second.

Alternatively if one of the two commits is considered stable (or can be
made stable) that one can be merged into the other tree to reduce the
burden on Linus and the one creating the PR description because then git
gets it right by its usual magic.

Best regards
Uwe

--v6sx7keswoztbuib
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYNZUACgkQj4D7WH0S
/k4d1gf8DrdGqJHfgFwSbg0CRPpbBNspGcPrJjFTf1hxwTBVobNXOo2bpWLe/1b+
caL3TNmtp0KOpa/ucfvM0laXD5W+Idm0q/ft48rrvwuijLgbIcMjI2vCN97WhWR6
Ke2UOLc92HmIViTgYVUXlbv7FgLLzuKifJaKoOlpox3zcxHQHBBts7LLLRfd+vJT
i545ClT1vSFGVZmr+VRV3M5Mfmo/ekCw0yeeZLWjfHe7KZfJ1RXYKAJrn2KRuUXR
A8vARXgjBaFFkAKp+zjBkiiVYNByXLlHDJnMxdnYNud6d87CCqYMuTJEvyHLyEaU
vq+3yxYgOJmvrbvE1RFcMsSyDxFqTA==
=qVqg
-----END PGP SIGNATURE-----

--v6sx7keswoztbuib--
