Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=VSL+/41dGlRAE2DewH7xSsYnjZSORahgtP/4qHW/Whe03GrVgypLiOpHWeFvEPVkScKL
	 h31PH29SisWtZu/hrEnCA5DNfLmtq0wB5/cHD2ksanju9M8phj7Hy5D8E0DDY8JWRYuSH
	 1PzaN7eN/al4cLV0cfUD63QpwFVUmBnjhOwJBLlZYBUJ1dKhooNET1YOA71cYNshtPuQh
	 LFxfJX6wNYzYQFOoRAeg72kiQ+4/1CRPHNgEpCQ/SfQuKXtB48gBz2u3AH9MDt/G9AlYY
	 aMHavu9Dv/5JSwINQGe6jmqwbKyebbUdpvE5av17vl0PxMSsG79oVr+cu0a6Ry37Ymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=22NgxZ/ZPkZRBB6Kp+KkAi3CrycQml0wVEgV2NR9bVg=;
	b=AQsEpgRrBII1F4QBRztMHsl93QIQCdY7Yxhf63xz6ne32B4yLy3eKebm/3ZRlTiu0EUr
	 qYAPnbkKi7pVJoHuFEHqZ9xoWe/MGtsWzfpcs1ir8xRYzjeXEDfBR3qvLCaQZsO1fx8Vz
	 B28fwUPC7qaeak2+Ye3m1eqvyutIPt8mA7N8exex5lbHMakFNLcZbcU7Dq3++8uClpADW
	 axaqV7qwRuJC78luPmglAwQrg4XDo/8LoHaRf3zCNr1hy7Jiqn/kbOnhUr2VycZJg4eid
	 mqdhj29eVT9L2wTxx41QmD8KdtwMPFXb172sE071QyjcjgFsvbgXDxjp9928mBGkDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KLw/02XN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B27C6074A99;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLw/02XN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704B71F01D68;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=22NgxZ/ZPkZRBB6Kp+KkAi3CrycQml0wVEgV2NR9bVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KLw/02XNwZ9IC5Y6hhmIIuVhlA02JEcK/VP4W3uzNA+0weWpQPcQo52QfhFjH+mHd
	 hl2uiJOovXGoBJROCsqACU7vIqWCajeNzE3VtQJLCmtjqO6y7gYkkXjF+JwHgz+TN5
	 +UMPzl4AkfsaWDdBPkdFOnbM4KN844KOwifoio//9GlzZ/49kM1QFDV+5fJNGkYQus
	 hY4B5YO0dU8BIn2+NghLNCCm/UPvxV5a6EGnqkT/qqCE77yRolQ0BkDVuXvTxmFYIS
	 dd/Apt02juY6Uj6Csp7RHcaS7vOrdnaFJBLeC1djqroDp8Di8hB8BSId55t3UTDgsS
	 uieKDfvxSj6ag==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, andriy.shevchenko@linux.intel.com, 
	stable@vger.kernel.org, jakub.turek@elsta.tech, soren.brinkmann@xilinx.com, 
	kees+treewide@kernel.org, jirislaby@kernel.org, michal.simek@amd.com, 
	linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org, gregkh@linuxfoundation.org
Subject: Re: [PATCH] serial: xilinx_uartps: register clk notifier after port
 setup
Message-ID: <20261214-bird-of-strange-imagination-0a7f2b@quoll>
References: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 22:53:42 +0800, Yuanfu Xie wrote:
> cdns_uart_probe() publishes the clock rate-change callback before the
> port pointer it uses exists: clk_notifier_register() is called at
> drivers/tty/serial/xilinx_uartps.c:1754, while
> 	cdns_uart_data->port = port;
> only happens at :1784 (master 07aa4b02beee).  The callback resolves the
> driver data with to_cdns_uart(nb) and dereferences the port at once, so
> a rate change on uartclk delivered in that window runs with
> cdns_uart->port == NULL.
> 
> cdns_uart_clk_notifier_cb() reads port->suspended before it handles the
> event; that load faults as a NULL pointer dereference at offset 0x1c4
> (offsetof(struct uart_port, suspended)) and kills the task running the
> notifier chain.
> 
> Observed on a v7.4-rc6 test kernel with KASAN, with the driver bound to a
> stub clock whose rate is changed in that window:
> 
>  BUG: KASAN: null-ptr-deref in cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>  Read of size 1 at addr 00000000000001c4 by task repro/83
>  CPU: 1 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>   notifier_call_chain+0x5d/0x1e0
>   __clk_notify+0xe4/0x140
>   clk_propagate_rate_change+0xf9/0x110
>   clk_set_rate+0x48/0xa0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000001c4
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Move the clk_notifier_register() call after uart_add_one_port() has
> succeeded, so the callback cannot run before cdns_uart->port is set.
> The registration only warns and continues on failure, so no later
> failure path needs to unregister; the err_out_clk_notifier label and
> its clk_notifier_unregister() are removed, and the two failure exits
> that previously jumped there now go straight to err_out_clk_disable.
> 
> Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.4-rc6 kernel with KASAN and lockdep
> (CONFIG_COMMON_CLK=y), with the xilinx_uartps module built from the
> unmodified source bound to a stub clock and platform device from a
> test module; a kretprobe test module holds the probe thread after
> clk_notifier_register() and the stub module's thread calls
> clk_set_rate() on the stub clock inside that window: the NULL
> dereference in cdns_uart_clk_notifier_cb() reproduced in 3/3 runs;
> with this patch applied, no NULL dereference in 1/1 run (that run
> still hits a separate bug introduced by the same commit, a division
> by zero in cdns_uart_calc_baud_divs() with cdns_uart->baud == 0,
> left for a separate fix).  checkpatch --strict: no errors or
> warnings, one CHECK on the alignment of the moved block, left
> unchanged.  The patch applies to master 07aa4b02beee.
> 
> A reproducer is available privately on request.
> 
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




