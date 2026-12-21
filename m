Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846579;
	b=twqb3+D4gExzUs46+0/gXQIfwAEjobuAlY2BjbJUxD3ZugJxsm1qAUqLU2Pl9b65O7OI
	 hzYHParKHWj4QvrKVWXPgOmAh7zlyE9N5t04Ak2TYcmnLNVKdH4nFCKMpp5bCiiqEldZ1
	 qYv0DHZoUKD3gwFTkvGUqU+F9GebJcosVjAhqWdBkkpMolYM3oCs+Y6u0Xv7+EqODQ3P+
	 JBRSZEmxYulSgUhslYPCHhgDjVoLFmSpyl3d6OxZ5Ip4ycKxJAQqp9lgSneg/EapqyD6q
	 Q1EFlU3yqNQjMMl5rvvsNjWe26Nd9+bn4eIX1qgv0yMLn4GWoMVva0Te+W5zTj9SuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846579;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kDxzY7LMND4AY4VWkRmWGLzMDPK8x+4FmPTmHksADgA=;
	b=oEQ6fJKsAsIp7E83KOajwOiNmXQW4lBcGRkQKJRTYAPzAK4BjmBSGH6mi/JQM40bFhjP
	 QM+dupjcEnemBgWabSQLEjfkY80dgCxMU2RkpaO1JXEqSYOBSmqzupsmzL7BvrMZwNKnF
	 0QNZjEQbA4B0iXKhHEz4PARpHCVfwPzjk92VDC/EGZOMvcX2STh/TioCOJg3S2vTTH6ly
	 CCAe5X0MwDn+zbnfup8XcK8TBk6la6YSoSf/1dus/5joxwQfSZ5+AiKQpGnlYOIFLMU8g
	 OlZh2ZFLgBlX5HLc1bquPl8ngpfEaLGFKoJusWdl9jNHwcT0vArmFhKTzJtUNxYNYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MlmT0CJy;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D94606A31A;
	Mon, 21 Dec 2026 09:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MlmT0CJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=kDxzY7LMND4AY4VWkRmWGLzMDPK8x+4FmPTmHksADgA=;
	b=MlmT0CJy4ydE/AIQuAMMkrBULBIt32WqqOQ2Fqak7UzeUfp6BVW9lA7HkPhKrJ
	tYNZor8aEdjdnru+iDGfeoG2i5E+vcGylICdW4FVpjPo0Ql/CuzVFwdzIsdLOcup
	K2RyTMb+aKXlTIs1fe9JXGBmAikXmNxjkAEFSqTulZgHE=
Message-ID: <bc163699-178a-45ab-ab09-cc033429ad7f@163.com>
Date: Mon, 21 Dec 2026 17:48:07 +0800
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
Subject: Re: [PATCH v2] kgdb: Warn against sharing the console UART with
 nokgdbroundup
To: Daniel Thompson <daniel@riscstar.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
 gregkh@linuxfoundation.org, jirislaby@kernel.org, dianders@chromium.org,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
 linux-doc@vger.kernel.org, workflows@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Xionggui Chen <chenxionggui@lanxincomputing.com>
References: <20261217073956.16265-1-evers_chen@163.com>
 <20261218022301.31414-1-evers_chen@163.com> <ayT9bwODv9bu0WdD@aspen.lan>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <ayT9bwODv9bu0WdD@aspen.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:QCgvCgAHWJDX9ShrJRczNA--.12434S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF4rZrWDJw48GFW8KFyxAFb_yoW5XF4fpa
	yDKa409F97XFn8J3Z7t3W7Wry7t3ykKF4jgry8A34xtan0qr1Fgr4Sq34YgFyDXr4rta4a
	vrs8XFyj9FyqyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIZXrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7BmYomso9dlbegAA3B


Hi Daniel,

Thanks for the feedback.

That makes sense. I'll use your suggested wording in v3 and
keep the warning in the existing paragraph without describing
the specific failure mechanism.

Thanks,
Xionggui

On 12/18/26 17:31, Daniel Thompson wrote:
> On Fri, Dec 18, 2026 at 10:23:01AM +0800, Xionggui Chen wrote:
>> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>>
>> When debugging CPU roundup problems with nokgdbroundup, other CPUs
>> continue to run while kgdboc polls the UART. If kgdboc shares the
>> port with the system console, a UART interrupt handler on another
>> CPU can consume incoming GDB packets before kgdboc reads them.
>>
>> On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
>> to connect in seven of eight boots when the UART interrupt and KGDB
>> ran on different CPUs. With roundup enabled, all eight attempts
>> succeeded.
>>
>> Expand the existing warning next to kgdb_do_roundup to mention
>> this failure mode.
>>
>> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
>> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
>> ---
>> Changes in v2:
>> - Move the warning from the kgdboc documentation to the existing
>>    nokgdbroundup comment, as suggested by Doug Anderson.
>>
>>   kernel/debug/debug_core.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
>> --- a/kernel/debug/debug_core.c
>> +++ b/kernel/debug/debug_core.c
>> @@ -132,7 +132,11 @@
>>    * all other CPUs) is a problem [this should be extremely rare],
>>    * then use the nokgdbroundup option to avoid roundup. In that case
>>    * the other CPUs might interfere with your debugging context, so
>> - * use this with care:
>> + * use this with care.
>> + *
>> + * With nokgdbroundup, avoid sharing a serial port between kgdboc
>> + * and the system console. Another CPU may handle receive interrupts
>> + * and consume characters intended for kgdboc.
> This doesn't read quite right. Your patch is an extension of existing
> warning (that other CPUs might interfer with your debugging
> context) so making it an additional paragraph seems odd to me.
>
> Also we don't need to describe the mechanism of failure. There are
> multiple ways for this to break. Racing to read characters from the
> FIFO is simply the easiest one to reproduce.
>
> Something more like this would be better:
>
>    In that case the other CPUs might interfere with your debugging
>    context. In particular, sharing a serial port between kgdboc and the
>    system console will almost certainly be unreliable or broken. Use
>    this with care:
>
>
> Daniel.
>
>>    */
>>   static int kgdb_do_roundup = 1;
>>
>>

