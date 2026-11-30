Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=VUXG/A9wYKoL9sBSKM2TuDJFaQD2ZjkyBR6Y67nLsbpjOSu8gmEZoq5rB0rsVuAZ/erI
	 +exXuL7F9DzkDOLX7m47Z6M/O48oTNLOkDzfbLdUQE8Lydn5tnMB0iK5xRuNrmixKHyM4
	 arLzNGHnaBk3cbGQlgdxyda1bzfta3ylFl40UVMDJYMc0I3H606Wk52Ue1G5dQMYUnJxg
	 lLrYE6PUeXyblsbl/vWSBjv0mXEdrHNivLeCBi0LwCt/o8irxgWbyQ6LXk3piPQhSL5A2
	 nmCNny/RSX+KF/6wkAfY+6j6NboraB7bzM9I3U51RvVlqf3d2LwH+lxHKw2J4BrA88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0MSw+lqQ8SSU7CpGg1CIEnIty6vFWW3xHFB7uHkPUEs=;
	b=AdJgiD2ahc4MTO1e9pQ3Rt4ba0pMKkfA3IjfKw1k11q0AwSS86zUTzgZ22LCLXsVlY6f
	 zovQQyqLbt7uf51oAzPOiXHdHd6vcwStg98BgwP2P34CWnsCMPLslktiw6FDOVeaexKDI
	 2Q5dglqBSN9Y1X7wRSCQ80aGETxCjyh6eGwJo1UM2H0xd2FqeC5Cjkh5s1Ox+35yvAsu7
	 B5iAWGR9IS1R/dbShXaJCrgh14YQrUt6v1oe3JlfqfpbWXGmu9YA46ZZExv4Nqy3g9dSM
	 pwjiQzSMPCttsmPW+KxCH/n8vo4AGuDHDV7I8DMpd54lIwl4Fo2bmv0WKm9WmvJE56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6SZcwno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EEB606A327;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6SZcwno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E111F00899;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004711;
	bh=0MSw+lqQ8SSU7CpGg1CIEnIty6vFWW3xHFB7uHkPUEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e6SZcwnop1eVezzwMPAdLp1wPrA9ocYPRFREa/9np8/AaadM9sFzIIDB6MkXSP7Do
	 eYUN1TcasPZjKhOOkrf/T8yu/QiCi+G+Ic7XjHgvFdmFE15GUNDAO6B9J0IoKvc9BB
	 RdIDaHXiAETH5O80ZXKBVV0flt6UfRtOhPrziJRkqQu2le5z9MN2CejpdozpcKppLE
	 fMmBYv5HmoVKQh4xxfqH5VvVeanYhn1Y9yNGoQIOXYY4BjA7DuWDSkiHXr5hMnBUv4
	 kmgx7lymj/RRN9rITlmRqoGhkahJOq8I2SzoINUZCYBc4TiMnJG40cIdA8G5hn48m6
	 qZ/W5gtvKaXlg==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH] serial: samsung: Handle clock enable errors in noirq
 resume
Message-ID: <20261130-dazzling-owl-of-chaos-2a5ca9@quoll>
References: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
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
In-Reply-To: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On Exynos5433 TM2 and TM2e, the audio UART gets its controller clock
> from the audio CMU. If the CMU is runtime-suspended and runtime PM is
> still disabled during noirq resume, preparing the clock can fail with
> -EACCES. The S3C6400 resume callback ignores the error, attempts to
> write the interrupt mask without acquiring the controller clock, and
> releases an unacquired clock reference. The clock framework warns
> when the enable or prepare count is zero.
> 
> Return the clock error before writing the interrupt mask. If enabling
> a present baud clock fails, release the controller clock before
> returning the error. The PM core reports the error and continues
> system resume.
> 
> The drafting input was the source
> review of the noirq clock failure. Verification included source
> inspection of the clock paths, an ARM64 Exynos driver object build
> with CONFIG_PM_SLEEP=y, checkpatch, and git diff --check. No runtime
> or hardware reproduction was performed.
> 
> Fixes: a8a1781b8726 ("serial: samsung: enable clock before accessing interrupt mask resister")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/tty/serial/samsung_tty.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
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

Best regards,
Krzysztof




