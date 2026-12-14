Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248811;
	b=vxl1u68U141eKsd1uz91hCZXyIkef2a0FPwW95mIx9DFoDxP0/kaaeP/tjtxUOcocVbk
	 FcVeRwcGxMKAu68+D3SqEqN3sCwB6FLyrvoFnUQHac5pjq+zP2PeNUP0q7Sk3tLrR+44D
	 8Own9ub7sm1IMYrZqA+D1YZ7on8P1YnFvDjmooZX7TWle2OuJjvGau1QIOevAgxxk+yxU
	 IxHpVKb64AJPt3jg6wb+rEZpg2XcWS1gSEqx8439umiIFBY2oU1BOUA83eZZsS/MkDv9g
	 bzFqVq9rnq330uTyJaLkRxNG1OtnNdzL0xcdIdxaJCkWOHFMgFytC20DVmFRUUORCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u97WDT6g5wmK7VK4B7UdQS+EMs9JimP4xZq8VOuInHA=;
	b=pmvcc1Vk5kKf7AQ85Xfm7Ozspy2EGz4BIED9vLFJgShTD2ADnV2SKALEjaup0fxxZpgR
	 VB3s1snPBvVMRkj89FyC2DHtwV/mQRZU57Snp3j6swy3XA7+x1wvXM7BoIeydOgmtA9KF
	 lmls7bxmE0Eu8UDk+Rk68pxkr6j0swI6wRs+pExU4xnrb5jn6Yud0dyl514xCjsi4Gks1
	 dXMpfJSnQW4tl3QAYq0kuxhFDgXdDXOIN65tAyKCyVZPfTxTC/4N1dc2zBVKVqMemm/gE
	 F+Bl9pYsZjfWnfH/LL0zbOrxVBh1mwpQz5/zhSn/WisAeACc+4Om2GSPlJQInhBrktA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="AD/Hd3lU";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C946606A329;
	Mon, 14 Dec 2026 11:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C946606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AD/Hd3lU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F19681476;
	Mon, 14 Dec 2026 03:46:45 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B5883F632;
	Mon, 14 Dec 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797248808; bh=I4UxrIcmbRqud/IOgqmsLNRXOPu+G3R/MohymTnXtLI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AD/Hd3lUmYILsdTL8IL4pjADFml08viRdJ9LwZcTi7xuHKT0sBB04ak2OkYalJOeW
	 3vgb+gObF/BSgSktFsG0yvGpCRoivEkZ6HiuJj/+xtlD1fMUD8tQ31ke6816pC/FI8
	 QUbQPyLBwL0o+m7b3IaacR0so5qVq9eulv8+ekbE=
Message-ID: <f411f718-3f4f-4451-9f17-1edfc4263150@arm.com>
Date: Mon, 14 Dec 2026 11:46:43 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] serial: mps2-uart: unregister the UART port on removal
To: Lingfei Cheng <chenglingfei@foxmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Liviu Dudau <liviu.dudau@arm.com>, Sudeep Holla
 <sudeep.holla@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 stable@vger.kernel.org, arnd@kernel.org, paul.gortmaker@windriver.com
References: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 12:21, Lingfei Cheng wrote:
> The MPS2 UART driver suppresses the sysfs bind and unbind attributes,
> but its platform device can still be removed. Without a remove
> callback, devres frees the mps2_uart_port while the UART port remains
> registered. A subsequent open of the tty can dereference the freed port.
> 
>   BUG: KASAN: slab-use-after-free in uart_port_activate+0x76/0x180
>   Call Trace:
>    uart_port_activate+0x76/0x180
>    tty_port_open+0x152/0x280
>    uart_open+0x39/0x80
>    tty_open+0x26a/0xe40
>    chrdev_open+0x1d9/0x500
>    do_dentry_open+0x490/0xcc0
> 
> Call uart_remove_one_port() before devres releases the port and remove
> the corresponding entry from ports_idr so that the port number can be
> reused.
> 
> Fixes: ce87122911f8 ("serial: mps2-uart: make driver explicitly non-modular")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---
> Tested on Linux v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
> platform device. Without the fix, opening the tty after device removal
> triggered a KASAN slab-use-after-free in uart_port_activate(), followed
> by a page fault in mps2_uart_startup().
> 
> With the fix, the tty node disappeared after device removal and open()
> returned ENOENT in all three runs. Repeated device registration and
> removal cycled through ttyMPS1, ttyMPS2 and ttyMPS0, confirming that
> the port number could be reused.
> 
> A reproducer is available privately on request.
> 

I'd like to clarify a few things:

- This driver is only used on a NOMMU platform, where any code
  can write to any memory location, so the security impact of
  this issue is likely minimal

- The only platform that uses this driver is deprecated and
  scheduled for removal [1], with the driver to be removed
  afterwards

Remove callback was dropped by ce87122911f8 ("serial: mps2-uart: make driver
explicitly non-modular") following report [2] from Paul, so if that is real
issue then other drivers could suffer form that as well. What has been done
to trigger platform device removal?

Cheers
Vladimir

[1] https://lore.kernel.org/linux-arm-kernel/20260908152808.3928630-12-arnd@kernel.org/
[2] https://lore.kernel.org/linux-arm-kernel/CAP=VYLopd8erCP9J9cTyZ+YubafKjWi3bHQp-swmyfyn2eZ_Ww@mail.gmail.com/
