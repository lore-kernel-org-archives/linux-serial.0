Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=yOK0iHZucxeMX2m2kdZxyIFxBcQphcag9stdfU2I82xSfFEne5T7bp7Dl1CFlPPUnmGm
	 SfyO9h2jNzYJeQLXcegMZ2DS3f3G3Yuc5OV71XbySfCFSHyPcPrEaAQhFl3xOdqpKx7Nf
	 i43sdaO7G9YqS0WdobzogfGlQkJ/XjyzmJh8pzs5kialt+wlJBFHe9XfcJ3AKI+Sc3QY6
	 ZD9xlZgdQFGUEmpKep2iNilfZ1EepnE98Gn01MExn4/X6bTtH+V8SrkXKud3qALE0k/26
	 A3ceWn2qzqg6LWB9qiZQCPj01oMiUwV8TbOUE32j9bacWfeE67dQa4s+xemMe01Rtag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ySx54Xxm8HnYqghIC1FDHaSO7pgDdGiCog5jRHTv/lU=;
	b=QIz0xh6RP4cQ+ctYOJGTGOPuX43fEadnGabZLiqL2jJ76oZlXeQpVeBTTErVjOyW85B2
	 rt/Rc28JodTb6rbil/Zo/IKmY0OhfjkRTwu070MQweokPeLN830RNYPw6meNaN+fHALLf
	 z6qk/3woUGth0/B5cOAdilBeDYJfyYrAaPNmwi5E83T2h/awzoHjfOWi0ArFcIpQCnvuw
	 VUwOpullKf88FbRtP1rTieC+CHVpEeB4tj9sDdB271slclIWtasbA5D57AivPFkJh6iBc
	 R6pH1vnfPrRrjAKUenDDgo0fZWDNt1mAGCCfr+NG4kJlMcdVtw9UB2BS7tahHCIIRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjwd+dI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673B2606AF10;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjwd+dI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A755F1F01824;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=ySx54Xxm8HnYqghIC1FDHaSO7pgDdGiCog5jRHTv/lU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zjwd+dI4TxC82myKtQQuJvnyPkF2U39z1thxzUtFJvPGikhzGpMtTVtqkK6HAFzp6
	 9IRqqUoFF1EUTMX/TLL9fjWHO70lKxUILutc735pBhwFFRKeB7kU7JsTtJH7u0lr66
	 YTlGkqutfhM23n7RYgZEjJ5D0eWbdKyg1Kt4plsvzadJ7+vDB6rCBVHts9UASqFiTG
	 L+Mm0KGJydvXx3pHGUOFVncNoTu1mV38pocLvGetKOflE2j3FGNJK3w53Cf/hIYIO4
	 +kQt7cb40f/oTsysj/hSaCrXWnPvVhmuZhyXJ5xNDqLv/fTTiXNdzz3oRR4h8MFqii
	 pk3vSEWohX0kw==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: jakub.turek@elsta.tech, stable@vger.kernel.org, 
	kees+treewide@kernel.org, linux-serial@vger.kernel.org, gregkh@linuxfoundation.org, 
	soren.brinkmann@xilinx.com, jirislaby@kernel.org, linux-kernel@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, linux-arm-kernel@lists.infradead.org, michal.simek@amd.com
Subject: Re: [PATCH v2] serial: xilinx_uartps: register clk notifier after
 port setup
Message-ID: <20261214-cherubic-rousing-rook-4317a7@quoll>
References: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:17 +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> cdns_uart->port is assigned, so a clock change in that window
> dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
> after the port is set up.
> 
> Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Register the clock notifier only after the uart_port is set up.
> ---
>  drivers/tty/serial/xilinx_uartps.c | 24 ++++++++++--------------
>  1 file changed, 10 insertions(+), 14 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




