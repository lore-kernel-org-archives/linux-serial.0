Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446782;
	b=Tm6/PVQEBuokXrLPcLW5aZyqeZGgBH4zVBWFZqZhXMcA3Za6vw1/BvbOhwqTQDB/b1oV
	 kC7eWckO5wQVW+iu3NVIU6fbv2Iiyk76z1b9JuRPTRKvKmvmjMRJIL64vb1sC6zOUOgTM
	 kUcqeUlluB7PkQCqODc9ZODTGCrqp7Wc4WXHQxTAfXgHp7BC0vUaitxGj6M2wzE7OUpKG
	 z+WKRFJrIZ7J6oExHri8CwdKTCnMOKZlhn9E7YdiB+FoPH0WUllP9v0h4vWo5kLqKNFnz
	 u8npa95vK1XVjS19JmAVuHBXOPhdjkfu5ydhOdfeBmspqzR3Wgq7iU7qOMPjU6fEzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
	b=znIt36EoEuzSDTk31fG0HocrEXRrNNBwaDrkrKbJfGqnoh4WZVXCmnlOM8/q5R+XrNP3
	 IHde8vpmUI3nEMF1l48wyRiohBkixuZRV+4Q8Tdb7gfPbLlqrnOE3wzSjBvP7xsDngnEw
	 2xYTFCiSxpOYyjSIrSFAp+7UzGpJtkrYddIECe6+UmNE9+OK5uu6vhu1R3tJy3M9aAuCJ
	 jSSSkAvGO8PPmT3TXiqbj/iaG8Xe+bfU0DETpiUVOYNJZnewCzbElXN7jNQz1+yoXSSP4
	 r2jj7gNRY6EFTxxhhAvBMJqn+IqRmP34MlZYGnI2TVhlhOLhUwyeN442pKlMDMdU9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sZGIt5+Y;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B1B606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B1B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sZGIt5+Y
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-720ef8fafc8so452541eaf.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 10:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797446780; x=1798051580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
        b=sZGIt5+Ya5fC1B8WpNzQ+/zopRaNrvDGai3RCmUHRF/eNILCpr6EWAtSu1GN1pvrdV
         EH9uxjC1pLS7jwfQlYrfQZSv23qzU9asA4fU2rWSoTfl+cZfeilSHlpyXTCrEoRDry8s
         VVAgbdY4EyQJIqNfiCwLwdWXjLAtRXgJTxsayNnHMm6YRki5b69lsLO3DCnomzu2xDsu
         qy7Ussd/OihuFCr7nAxTFeDRZ4eVB4tcQXlSBqljI4ea65sPaJGiaPw57ZF8q2xhZe7U
         FCBWv9rp1iQjrvvrNCVqjsoNpqClnHlqgq7vYyQfQRvFTragtnzm7dBK3eecA0BXGrXO
         0cGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446780; x=1798051580;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sa64vvLK0D5AV8uHtyGpneWgtmkDSEtPxUpocjpbl5o=;
        b=G7NuqwrzFzhTmYN5xMBJluLEhon6ERKXPS8vI1zOTLHrrtBZ02s1G1SmSbxd/Mk90b
         lPcwxa8AX5oFcrH7wUXiTyz8MoY/iqLHM8bOfj+KVffhhfyzyTf45C84ozN9Cxrbq0C8
         5HQSDwz9y2tucsL0LYPzIGxMIoDBmwpCWWkgrVswNY7BbBLD+qMP7lGHu6qdSR1EOOBC
         qKvvT/VY+uxp/fKx18UEt5gcRNR0VogugGrF629iGNMRSKcEafjl0AOvoT/cBP8VmUq/
         zf8moKcnOcE4PIU+RA1i/L575Qb+wy3OJ+tjR+di4zlWqvCCvDc6Zhyizi7BTCbB9jIw
         nWBA==
X-Forwarded-Encrypted: i=1; AL+hErGyR72AomEMMMibXVt+lDfeYcIJFzdkm4yElp5ISSfYUNDz7pQZ6LmUQm4rO1P5IFTfDJ3OHjPC+imY8Qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcbwTCTR5Ai/MlX36O75KVuoslJ/cJkofeEPNVSvKH/kS+oowy
	sktyCfLRfJqcmfUTD1dOa1dLxXQILwXFaIvCF21HgDXh63yoYBCRQo3XyJ99QoSsY1w=
X-Gm-Gg: AZFdTZf1eZXXlOUhLuoa3FWGfjnHBShim2ZjhPORc2M8/sHy/WWK/UJFpaLOzF+IidY
	uzJhPdUEXY+R26BpT+ICezSEd8pYPbeeWkyBcdyEnRnWGRj5glPk6eYcUpolSFDDoXdSBwj3JaA
	P5eNdbUbHU8rjgi7npQldPnPCwTYxB2jwHvT1fKOQq9l8DJn1CZhjg34PBtP6xdQRYh2U53F4Ut
	AvWlIcxZmXgwOb8sAE0sYkL7PTm8fVC+Ce4/cexpwlREigOecJhBDCLqFlRBahfkkB1O5ylalgj
	+jWyVMSCAmLxK1CJCcI3S1Gs4OhhNKb2RtgFahfSxNq4fhYRmjHWe8rEkUbTc8vnSsERzNU7MqQ
	cDli+2d2TqFDO+SOYivtS+vFabMJ2ZwHRKefq0hwSrrG/I+mG6EQqGwPGvPaPwkSRUu3I3cLVP/
	b7gS8yvW8xv8HJKTQUGxrktx/DRU0TuZdSQdRSPMfiAyK/E5w+N+pQCkvr/+aYnPuZYzTb83qqu
	xgGPxGJLkyRt1gDSlkzbk8lYj19VfLSFWf+OnC7C+4lc7VA24ZiJkpZ7toZuk7NmTlaHMsClHZi
	SBMxnrSOwNKNJ9L19ZCjxufgit6qay9fm4YhhSV+PxW130fzSE7rNLU9YtLbekft2AgGodVEXaI
	cPFfrtR3z6znsOwgpp3JAxIj3nhvTP4P013tTxvqjnnt5rJnvpKplj9Xqt5WYmfv8nlzv
X-Received: by 2002:a05:6820:8949:10b0:71b:b214:e09a with SMTP id 006d021491bc7-71ff4d7d8a1mr1948194eaf.61.1797446780356;
        Wed, 16 Dec 2026 10:46:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm5759040eaf.12.2026.12.16.10.46.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:46:19 -0800 (PST)
Message-ID: <2112c537-ed64-4aa0-b93e-bbaad7969c8c@kernel.dk>
Date: Wed, 16 Dec 2026 11:46:18 -0700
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
Subject: Re: [tty:tty-testing 66/71] drivers/tty/n_hdlc.c:544:21: error:
 'file' undeclared
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
 linux-serial@vger.kernel.org
References: <20261215145420.JNOhxbB4-lkp@intel.com>
 <2026121612-italics-colonial-8e39@gregkh>
 <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>
 <2026121602-snowbird-chunk-35cb@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121602-snowbird-chunk-35cb@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 7:33 AM, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 07:10:00AM -0700, Jens Axboe wrote:
>> On 12/16/26 12:33 AM, Greg Kroah-Hartman wrote:
>>> On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
>>>> Hi Jens,
>>>>
>>>> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
>>>>
>>>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
>>>> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
>>>> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
>>>> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
>>>> compiler: sparc64-linux-gcc (GCC) 8.5.0
>>>> smatch: v0.5.0-9187-g5189e3fb
>>>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
>>>>
>>>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>>>> the same patch/commit), kindly add following tags
>>>> | Reported-by: kernel test robot <lkp@intel.com>
>>>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
>>>>
>>>> All errors (new ones prefixed by >>):
>>>>
>>>>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
>>>>>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
>>>>       if (tty_hung_up_p(file)) {
>>>>                         ^~~~
>>>>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in
>>>
>>> Yeah, this is a real breakage, let me go fix it up...
>>
>> Where did the breakage come from? Just curious if it was my end, it was
>> all compiled and tested. But if it was from me, want to ensure I catch
>> it going forward. Or was it a merge time related thing?
> 
> Maybe?  I don't know, there's been lots of changes in the tty tree
> recently.  I just merged the one line fix in with your patch, not a
> problem.

Sounds good, thanks.

-- 
Jens Axboe

