Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374919;
	b=PskTJxDkY5xAAUvtGUj8yHyx/1Jt7vOKuW8Qwf+IbAA1nDCEURqBoVAqTICn4Pb4alQf
	 YY+hFdCHfV6cjlkmu/b30HqF5G2LdrP3OUL8u7Nz4c+AFafwOnGwc8sok/MbkKJXP2yS2
	 tHuKB+RPZ+KaVlWEAuDSWSVQFj/Qns7N8ddkwNZ5SLO5umoiraPCSr9U0iX90mDBPBOPz
	 r3Zp5gc1V9mkXZB102WCUReusgpBWQkgVLHDOTygGwHTNw7n+VV80H8j6WVtEgTesMZpu
	 ftq86GV/zLnw4Jjm679eUUmmNXSspZ8UKP8E6sReeUlbwQ/BDW1BnG2Dq0j1JfU+XcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QdlR/V55k9iUbLgW5estuCS+E+OKUBX60q9Xx9naDrw=;
	b=vtCE3VSpggHRzAFuZOCgn1R+HTDah67EX63q1do5+ecNHDMDSVfiDD/mnMHv77ZjTem5
	 zKX6fJFQ40Sgv1b6kQ0QMMX7t6p4yb5TSjE4uXK5ZeuAs6fP6DpbUM594xrrX5sgtbEdS
	 6hoN9jp4ckA/a+3ZwrdD9yQG6BT8Jpv9ksCB3monJu7ieQC7i1vm40LYtCsGCundRFrbZ
	 AVxsejyxvwqOaeh5ageNcqDzd9lz2NdMHfMkAUUxUFYRcvBvWwXm5Oq+iF2JKvauJdFa+
	 Djy3Q/bYee/PgApDwrguudt7nM3RPotJaRB5YkJcir5eL0QGIXqFD6a2cwloVm2dKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BD4Drcmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0038606A33A;
	Fri,  4 Dec 2026 09:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BD4Drcmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E289B1F00A02;
	Fri,  4 Dec 2026 09:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796374919;
	bh=QdlR/V55k9iUbLgW5estuCS+E+OKUBX60q9Xx9naDrw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BD4DrcmyUJ9fAcdQNJJFFZuXhX0g4+P6c2ZTrIkYejbWawEanP7w3LViwbQkBwJOJ
	 NQIvf3x3BMeScCq/QFYYeCsx91HzQzJBWtVGTQ6p4HmwkGkhTrZo0ENu2riNDDZ38K
	 OfRZtqqz5AbWEjQ6Z21ut1dE0vmJ+G98bHQV2ppA=
Date: Fri, 4 Dec 2026 17:44:48 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/8] serial: 8250_dw: describe the Allwinner H616 and
 A523 UART configurations
Message-ID: <2026120437-earlobe-pregnant-a99c@gregkh>
References: <20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com>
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
In-Reply-To: <20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com>

On Mon, Nov 02, 2026 at 12:55:15PM -0700, James Hilliard wrote:
> Allwinner UARTs use FIFO-relative receive thresholds and an optional
> register layout that differs from the generic DesignWare integration.
> Describe the H616 and A523 integrations through dedicated compatibles and
> common sunxi setup helpers.

<snip>

Ok, I have _way_ too many patches from you in my review box, and no idea
what is and is not the latest version anymore.

So I'm going to just drop them all.  Can you resend all of your pending
patches that have passed all of the most recent reviews (after gathering
up the acks and reviewed-by from them)?  that way we can all start from
a known-place and go from there.

thanks,

greg k-h
