Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493072;
	b=V5J19jhK7yHHwDBgU1OLf4einwNsDyIt+MA99RVXzaWvcrxWwICnBMZq78G1hbb8sWvj
	 EdXPFXOL1iopkQHFTjIQAgdMVTGf2pHhyzYsS2Hs0Ug50r2oveUosBjHuLkcxa5h9CVqK
	 hv6DQd13032/VSfxyXoSTUDfse7xflIt/wECRuVmM/X1NRVn0EvVRIYfwrYDjpLUXJRA2
	 kv2pZW/PUk0Cca7qbYmOfNCO/BZd8/AkybD2fNJdMi+QltaObY0OwXvxsmAgfOpwm7Uun
	 LzqCbvOaelqUNdbsjldUaqYbIKQGpwJ0FIk9PyPXCWdkR7vW9RvhBc2R5s1CCecLD0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493072;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+XKhS2W61oTkWeCJYhiCDYcTx7hJBErCBMHcrQ1GCGk=;
	b=EhrvfBQlg4rNZN5+e+14VipcuY5Eoe9uTOlid43tW/G3gLo91JwHmR3T+DDFQ8+rrdIq
	 LDaA3fmWItkmyLh5S+ieeSFavTNmuARfLwFfUcthKB1hm0GJNWA0n00fZzd8prurOHBkk
	 NCjCVDnukSWIYAvLxs5FQdZ+wb6ssRGE9SMhv7GHcdFn3QttP2cSuMj5D49fOvsiLO0T/
	 KfdhJKAmz4mwOa0eK6opoubTN7f0EquFl9z1yFtvGKRI7yLxLEvuYUzbiNhRh8yTbxVbj
	 CTD+OkgZOdCWwn4q7AeVXSahtx9AGB+0N2td0sr70vfLudi0mf7zj+jiODpGOFU9qBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pcWyoI4W;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9796606A31D;
	Thu, 17 Dec 2026 07:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9796606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pcWyoI4W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=+XKhS2W61oTkWeCJYhiCDYcTx7hJBErCBMHcrQ1GCGk=;
	b=pcWyoI4WL8PJExFeP54TvjjSRDAYi9reiwPK0mKiVWTKKVvm3nsAgT3pnIFqWE
	J43MilItACrSqB8XrWwppRriHYI4LSeGacr8vvpMWQ+qIbaABBLFX4NkVwlo4Q62
	DA0U8YOPNvSQiXy4tyhXNgFR7UgLKxsdWo9WNfKZDVfTM=
Message-ID: <4d276807-4c10-4d94-bcef-c18c5e7892fd@163.com>
Date: Thu, 17 Dec 2026 15:36:59 +0800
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
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Daniel Thompson <daniel@riscstar.com>, jason.wessel@windriver.com,
 danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
 kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 chenxionggui@lanxincomputing.com
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh> <ayKWIW18A2bZ9zjz@aspen.lan>
 <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
 <2026121704-grinning-reproach-5866@gregkh>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <2026121704-grinning-reproach-5866@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PigvCgDnvTwbkSNrIR7gMQ--.65195S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr1kAF1xKrWUCF47uF1kAFb_yoWDJrbEy3
	Wq9390ka9rAayjqFnrtr95XFZ2g3y09rn7J34jvrZayas7JrZxKa9FkrsYvF15JrZ5ZFsa
	yr18Z397J3srWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjVT5JUUUUU==
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6x0PGWsjkR3BcAAA3V

Hi Greg,

Thanks! I'll send a documentation patch and place the note
near the serial console sharing example.

Thanks,
Xionggui

On 12/17/26 14:38, Greg KH wrote:
> On Thu, Dec 17, 2026 at 10:10:57AM +0800, cxg wrote:
>> Hi Greg, Daniel,
>>
>> Thanks for the clarification.
>>
>> With the default CPU roundup enabled, sharing ttyS0 between
>> the console and kgdboc worked in all my tests on Linux
>> 7.4-rc1.
>>
>> With nokgdbroundup, I observed failures in 7 out of 8 runs
>> when the UART IRQ and KGDB ran on different CPUs, while all
>> 8 runs with both on the same CPU passed.
>>
>> I have not tested earlier kernel versions, so I cannot say
>> whether this is a regression.
>>
>> Your explanation is consistent with my observations.
>>
>> Would it be useful to submit a documentation patch to clarify
>> that a dedicated serial port should be used for kgdboc when
>> nokgdbroundup is enabled?
> If you think someone will actually read it, sure, please do!
>
> thanks,
>
> greg k-h

