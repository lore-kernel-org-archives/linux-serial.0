Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430204;
	b=g/JLgNcrzQbqN89zazshndLjfEAmHzWqWAblzT6WhUPbp+yiFh1+wBBAmMAmPVdagcis
	 mj2T5MCe2++m9QFtcby/M+urlGrbrp6nqkRP6uxtQau+dr+DEuR89XTD7XRztXVGHNtt2
	 ay8zmwHiZVxilZtWo73Z9QbU9aq6xB5jawPjPqyTlcWYmQWZ5++U4E2Db9sANJIASUSVK
	 4LMjVhaqv66UjHgOznPYPxzmtbFFeHMr1LMUkY+GD14vlgU+UR9xtFsyJmsI44rDzd04W
	 yyrbpqU0ykcGGYyj92Acxnd/C8SkObbOA3kM4F8mkfA6Fd9o7dSgIYLz/DW0s5l6NAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
	b=WrsJV658xD1/2lOte2n3CAYgjUKKnqVQJWvkxkhG0aY0tluMiPtcWb/o6ItXhUtI/iqk
	 rd57ecWa8yRA6tYt5g1QCNSE7xJrEldiEyBvo9QsBEvfOUvrlrh3hJjiRWGfCKjCLwqwh
	 fvSYMmmC337HTCjHuS9vbwUk+iyIxzl3nYG20Jr8Du1VG6GO5jeA0nnmAh19p9/kh9T4b
	 tqWQXIGXhcZtqEJiHsJN7iFWc/1S5aJVaybi7ZHaY2kQ/cSoFIAuF3brMf1tpCgiXbgPk
	 kDCgqqamyRR3bODLlQcCzk7EQ8WPhIRVeBXcpxNZDt6g+lt0d9JjCemUL33yvbA4+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ub3aJzov;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814E3606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 14:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ub3aJzov
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so2606452c88.0
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797430202; x=1798035002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
        b=Ub3aJzov7LFkQ3lIYww88RCVjqSm2wXCXIMGawBzdipv4NYzdXBKjP5uDUxHyxQRpM
         GM54FEJUSX92sVxODF5GV7WVajZE64xL93P2C2Mupth2Uk/GAk6JkcvWFQJsOsF21pdq
         47d/pZuo/7/iso2v0fLXFYNrQ3aTz2njza42OTn7D68lNbLtgISLftZtjqgGa9Itr+Xb
         6p8gYfw/cpTRkcmbBg6tj8UO6q9xGU3erEtwUwGFiNIdIK2Vdwo/LNMe+xGNTjwhm9HK
         pNLH3KBu2wNTc1bEWqN3tquAzudRSE/XfkNHEIl5HjULQXDoWPJptkNbMf7WyJDZDpYt
         5icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430202; x=1798035002;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxoZBVni5NLyCCl3w/UFyXAV7F20xZ+m5CCp+MS1Hto=;
        b=NXoourRPO4jS1tJOarN4sew/ScmGVfZOv5Z6cfZM8nVRRc9P8z5mRhh4AatVeHLul2
         A9CTeiYb4G8Cp/0leAlAOw6gExQnr4PNNsbnlsD8MVeY+7oVjayf7lzjMvCr2LyrxBwm
         aORK62vyAc+5bGsd4a90JMJoT9oaU3QF5zGBqWNwAr4SoCBfWkyglq7D8funNlyGgMOW
         4u0Uuon1kBPynHHx3QgK+gcMUx0sZgv56teAOfNZGx3dVlS52wOexZZS5G+7E15KRInC
         8ZkdIIVnEAfTRQDFKv43RPN07nlR59MMIXYzPT/nB39gF9YEZjj9wS3I98eN3SJQs2Ma
         kM8w==
X-Forwarded-Encrypted: i=1; AL+hErFgoNO0zMykZhDAs5WRlrmI1oWrU4ZUWr8s6pM9s6p3wr8+29SsUAUMul7ppwc6QIOh6UDM6FE6E90TXHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Pu+aE0cuCtqYMf1vYKYEFCZFrJrt6gLtoc0YKofODaSgTN9h
	syj6sf7IZVsNaFB0dCHwLPGxG7nJN4sga2AqWfRx1S9ZR5Gr7MaPhqE15QWohCYh8MY=
X-Gm-Gg: AZFdTZdUzOv3+68qkPOcRIu2NNJS0zjuI41Zuvuy9fT0+64I4KfN5eb9k907bDCeXtX
	sKTccKig+oRYoSru9PWDRrb/3e2xGF9t2hh7AY6zOvUVPvAllFLTpnHxwWEzGjB53C9yZci+LKz
	yH3mw0ge3JwU0Yn4IHN8WU8DSvKid2TBIpBg+b3claSjMzb5Gfdr/8n/tJgYefv8YhpFQfL8qIu
	npI9Gbi/ad4Q9+mhy9LGqkkREweSILInmtJnwUa1tA1c32AO2/dRxWaHd31KGxYO3illg61VY5u
	xsAW03/I6nPKjINj5nXOdtbmA1sGonwEkk6N/Zre8fzXgvkrr5Hy/miqyEfFgr5t42EFz3TCVz3
	2bDqQ5v7Gpi0Xc9Qwxgh0d4Myb875I5I7tiG5somvhRbtMaCkccBm5tAfX1XXcI4LnWpkxW4udb
	3pKnR9UyzzWH4tOCRnRAbH6qQE5nmivIHqjlpvDm+l52nhq1MGOZXCeIxAqvLwcXKiLX1h/Hx8G
	l7TuW+AfuyPLwO/Y0XRYcWlMqmYiOZeS2tXLimnGKGlnfin8tJrguhGtVkbpFV3oGWuuWbLaLIi
	IFiqS5BZoUqB40eUj2mC9kTdJwOd3hb8ceCC9icErQp1j6KErKHv8Sko/gy6LPwQz9RUBUMouXp
	npdZNDjdIkM16PJp3gBqzbZm52HVvRiJIczd4Bu9EIuqQ2oCuBSgiFwPHuz8kSZL1lsbVcA==
X-Received: by 2002:a05:701b:240e:b0:1b5:94b9:2c90 with SMTP id a92af1059eb24-1b8ee7af248mr2071649c88.27.1797430202300;
        Wed, 16 Dec 2026 06:10:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm10850209c88.6.2026.12.16.06.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:10:01 -0800 (PST)
Message-ID: <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>
Date: Wed, 16 Dec 2026 07:10:00 -0700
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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-serial@vger.kernel.org
References: <20261215145420.JNOhxbB4-lkp@intel.com>
 <2026121612-italics-colonial-8e39@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121612-italics-colonial-8e39@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 12:33 AM, Greg Kroah-Hartman wrote:
> On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
>> Hi Jens,
>>
>> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
>>
>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
>> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
>> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
>> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
>> compiler: sparc64-linux-gcc (GCC) 8.5.0
>> smatch: v0.5.0-9187-g5189e3fb
>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
>>
>> If you fix the issue in a separate patch/commit (i.e. not just a new version of
>> the same patch/commit), kindly add following tags
>> | Reported-by: kernel test robot <lkp@intel.com>
>> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
>>
>> All errors (new ones prefixed by >>):
>>
>>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
>>>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
>>       if (tty_hung_up_p(file)) {
>>                         ^~~~
>>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in
> 
> Yeah, this is a real breakage, let me go fix it up...

Where did the breakage come from? Just curious if it was my end, it was
all compiled and tested. But if it was from me, want to ensure I catch
it going forward. Or was it a merge time related thing?

-- 
Jens Axboe
