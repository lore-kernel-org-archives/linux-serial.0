Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473526;
	b=PJnXRBR0Dh1A+NEigP0vTAOi9KyG/ovFeQXrtonPKn6PFC8uvBDaFcHgJf7VCBUmFYlB
	 1mwlXA4sHFHgaRoLISmJG2zblrX+Ol5EU53hxiuE1SfCZLCmWqn1amGDUWQHQw4RJWr2U
	 QNC0JTz/RuGma7kUhqfh8jhb8btvmrY1OHTOsVsrEgZaNqWfmdRMi6eyPcoWCqrovcbom
	 lyNl3cL7Divc+zLaLvn+7u2ptO2oPcT0heEGS8jbT5PBnRGLRKMjbcvH1CgXcgWd7TZTI
	 dpVMwIdGZWq/vdaOv3V9ZK+jId/ddbbombsyPKe7NiyYNG2nAczjm3IQts3A8bC/CJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473526;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fItgOFWGm/8vgEiMw6Knqz44rTc+rfkv92nx9FUuObU=;
	b=F2lGXEOMImf8udlHKw6J5ciAXI5WRwWeOTaAxrmqElnp84lu0/u0U+bCFkWKr7gL8eli
	 ZiTx6PGqbbV0RiURVRWXQ9Ow/ABMCIHOkw6p1djnEsc2yseJxqQCbhA8UpW6ydazyl338
	 JJmmy1IaLkwbXKatNRcsG3E9MsssUUBLJuampZ9c+P5bNDutXos8bvfuqRRkvJn+MxCSu
	 ZGSDt+LS2hIwDpvJQwgla0UXUYD4Rc7JU5yOsGFt+q3qIwLm0fZV8LzbYuo20nRLHmUNo
	 f1YjiQCVs4sjL40b2KvWQModPZS90KYnsRk1TUDInm9Dv2GWavcapIpwbN9ugDvx5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Vjr/RUSe";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BCC606A31D;
	Thu, 17 Dec 2026 02:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vjr/RUSe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=fItgOFWGm/8vgEiMw6Knqz44rTc+rfkv92nx9FUuObU=;
	b=Vjr/RUSeKrmXKQUP4b4E4q3TbwfeNtUJ9W2PogpGLMm9sWksRr2E1AWyuTBR7m
	hC61k1eg0Mq/q3Lc6UVGIm49G80xLOfn4zV9xM5JByPf1nSKbSA2MhAeyWcVOZW0
	bmeSkzeOnIAMODBnDg1tR4FB05AkjUxLxE3n7JV8CjNUE=
Message-ID: <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
Date: Thu, 17 Dec 2026 10:10:57 +0800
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
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
To: Daniel Thompson <daniel@riscstar.com>,
 Greg KH <gregkh@linuxfoundation.org>
Cc: jason.wessel@windriver.com, danielt@kernel.org, jirislaby@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, chenxionggui@lanxincomputing.com
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh> <ayKWIW18A2bZ9zjz@aspen.lan>
Content-Language: en-US
From: cxg <evers_chen@163.com>
In-Reply-To: <ayKWIW18A2bZ9zjz@aspen.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wAXBDaxRCNrQnMJPg--.20463S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1xWw1fGr4UJrWrZr4UXFb_yoW8WrW8pr
	4DtF90yFZ7J3Z3G3sFyw15WrWrA398Cw4j9rn8Ga4rZFna9F4Ig3WSga1YgFyUJr1FvF10
	9r4jqF95CF1qva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIZXrUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7BLg6msjRLK6swAA3D

Hi Greg, Daniel,

Thanks for the clarification.

With the default CPU roundup enabled, sharing ttyS0 between
the console and kgdboc worked in all my tests on Linux
7.4-rc1.

With nokgdbroundup, I observed failures in 7 out of 8 runs
when the UART IRQ and KGDB ran on different CPUs, while all
8 runs with both on the same CPU passed.

I have not tested earlier kernel versions, so I cannot say
whether this is a regression.

Your explanation is consistent with my observations.

Would it be useful to submit a documentation patch to clarify
that a dedicated serial port should be used for kgdboc when
nokgdbroundup is enabled?

Thanks,
Xionggui

On 12/16/26 21:46, Daniel Thompson wrote:
> On Wed, Dec 16, 2026 at 01:49:12PM +0100, Greg KH wrote:
>> On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
>>> Hi KGDB and serial maintainers,
>>>
>>> I see intermittent GDB connection failures on unmodified Linux
>>> 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
>>> kgdboc. With nokgdbroundup, the outcome appears to depend on which
>>> CPU handles the UART interrupt relative to the CPU entering KGDB.
>> Has this ever worked?  Sharing a tty is generally never a good idea, and
>> usually never works.
> Agreed.
>
> In the roundup case then the console and kgdb can often coexist
> (assuming the specific UART driver is designed to let them) because,
> once all the CPUs are halted, then kgdb is the only component
> interacting with the FIFOs until we resume execution.
>
> Whenever that changes (and with nokgdbroundup it will) then you will
> need a dedicated serial port for kgdb.
>
>
> Daniel.

