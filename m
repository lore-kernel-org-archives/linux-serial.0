Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560191;
	b=oU+2769lXJ9BovmUjyr+7GG6m90C4biuvzG+lokrOCK1SMfFUopt1yD5+G2NBz5d6mva
	 VNArBGGhP4jmnO1dsJu6YOyCHTDJBMU0chHdOfSLYKAYX4T8ucQlmaVIg+5EX9vGslndM
	 w2xDJWAmvkt8EPAZHojBI1wWkYTDqMl1LkagkD3W+sjT4tAqm6sR6JqYS048M9ukh1YWU
	 rVNj68pTek9GjPZ/S7vHDp1hY75qssn2BxJCsG2iPYgfPdzFR3q/h696CB19pmnj83Q2t
	 JMtJ5lum4FKO0mY6y7R7MPdo73PWTLIuRfWLegLOMFiBRia0ykBylFu8Eu3AM2Y/bZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560191;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=N/vgiNrQbXqeNRX8nRBNIAdixeCRkBaZuMl233bg1nA=;
	b=KXzczH1HhnFIS0KdoKzJC25z3fV9Em6g9aYXVUzCDREb9eaijf+S0Lk4JIHw5PA7XgSJ
	 he5k/xh1McnAi5MHpvJxOBW9G6sCdnY+d9sn5dNItzZdyaSTj1t+9Win7b0OwCspKYXbu
	 mc7M97dw6N9y+KONhQ3utYGgv+HFT3dXeihpNnbfnLz2uFMXKZ5PvScl0orF64hhz48zv
	 SGVcnxTDydbrSYXzBtqI0mFw1RNzLcTEHPUIsVuOCxJsyraKayKOTjZn9wQMrhXqq8X5R
	 Udhk5Fb8OiaygX5CIBIotHCqL0axD0jeXn0CdfN+gV9VeWw5CI6YJlQjzByttfDMheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EXvMm9D4;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A65D606A32E;
	Fri, 18 Dec 2026 02:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A65D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EXvMm9D4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=N/vgiNrQbXqeNRX8nRBNIAdixeCRkBaZuMl233bg1nA=;
	b=EXvMm9D4Kb8OWp3hgy4mF7SVjrvORqLpagsUrtERmaqiykKlPU/9DAi+Soj7CO
	jIfHAQvdt/Si79tyKHf6B0LqejBlK4Jqinvtxm7DG2/irP1nbLjmRelk3k47jLGt
	VRzIZGYKWWt3pr1G26eB0v3odg6Y0sEvkzv919qpOZB8I=
Message-ID: <5ac0c3a9-096d-436c-8655-5dd918c681b9@163.com>
Date: Fri, 18 Dec 2026 10:15:29 +0800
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
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
To: Doug Anderson <dianders@chromium.org>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net,
 gregkh@linuxfoundation.org, jirislaby@kernel.org, skhan@linuxfoundation.org,
 rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net,
 linux-serial@vger.kernel.org, linux-doc@vger.kernel.org,
 workflows@vger.kernel.org, linux-kernel@vger.kernel.org,
 Xionggui Chen <chenxionggui@lanxincomputing.com>
References: <20261217073956.16265-1-evers_chen@163.com>
 <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3399BlyRrF0JKPw--.2604S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF13GFyxXw4kJF17Jw1xuFg_yoW5KFWfpa
	yDKw1fKFZ3J3W3G3s7A3WxJrySvrZ5Ka17Kw1DJryDGFn0yrna9r4ft34Y9a48WrW09ay0
	qFWqvFyY9F42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIZXrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7APZ42skl0PowAAA3m

Hi Doug,

Thanks for the feedback.

I agree that documenting nokgdbroundup alongside the regular kgdboc
configuration could give the impression that it is a supported mode
of operation.

My intention was to make the UART receive conflict easier to diagnose
for anyone debugging CPU roundup problems.

Updating the existing comment in debug_core.c sounds like a better
place to capture this limitation while preserving the warning about
the intended use of nokgdbroundup.

I'll send a v2 with the comment updated instead.

Thanks,
Xionggui

On 12/18/26 08:27, Doug Anderson wrote:
> Hi,
>
> On Wed, Dec 16, 2026 at 11:40 PM Xionggui Chen <evers_chen@163.com> wrote:
>> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>>
>> The kgdboc documentation describes how to share a serial port with
>> the system console. With nokgdbroundup, other CPUs keep running and
>> can service receive interrupts on that port while kgdboc polls it.
>>
>> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
>> eight boots when the UART interrupt and KGDB ran on different CPUs
>> with roundup disabled. All eight attempts with roundup enabled
>> succeeded.
>>
>> Recommend a dedicated serial port next to the description of console
>> sharing so users can take this into account when configuring kgdboc.
>>
>> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
>> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
>> ---
>>   Documentation/process/debugging/kgdb.rst | 7 +++++++
>>   1 file changed, 7 insertions(+)
>>
>> diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/process/debugging/kgdb.rst
>> --- a/Documentation/process/debugging/kgdb.rst
>> +++ b/Documentation/process/debugging/kgdb.rst
>> @@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only make use of
>>   ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
>>   a built-in.
>>
>> +.. note::
>> +
>> +   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
>> +   If you share the port with the system console, another CPU may
>> +   handle receive interrupts and read characters intended for kgdboc.
>> +   This can disrupt communication with GDB.
> Hmmm. Documenting this here seems like it makes `nokgdbroundup` an
> officially supported way to run kdb/kgdb. I'm not actually convinced
> it is. In general, I wouldn't expect kdb/kgdb to work particularly
> well in this mode. The debugger, for the most part, assumes that all
> the CPUs are stopped. While things might sorta work OK if they're not,
> I wouldn't rely on it and wouldn't suggest it to anyone.
>
> Grepping for `nokgdbroundup` today shows zero hits in the
> Documentation directory. The only hit is in code, which it looks
> pretty clear that people shouldn't _really_ use this option unless
> they're actively debugging roundup problems.
>
> /*
>   * If you are debugging a problem where roundup (the collection of
>   * all other CPUs) is a problem [this should be extremely rare],
>   * then use the nokgdbroundup option to avoid roundup. In that case
>   * the other CPUs might interfere with your debugging context, so
>   * use this with care:
>   */
>
> This makes it feel like this isn't truly a documented / expected way
> to run kgdb, and thus it sorta feels like it doesn't belong in
> Documentation? ...or it should be couched with a lot more warnings.
>
> Maybe it would be better just to update the in-code comment warning
> that if you use the option, you shouldn't use it together with a
> console on the same serial port.
>
> -Doug

