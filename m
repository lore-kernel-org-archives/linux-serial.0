Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=s/cibig0ZfsQT27jIkqgIlwyRfLqtkmAC2zGOM/2Qlc6wqGYgn0EDESNVq5+Pdh8jMbo
	 jer/Mt9pOn00MZTsneoem2/Tu64LDmxae1bZr2lHmyt+3k+tU5D534mJZBNJzj/Mfq0+z
	 XbN5GVpX4qugbx5Rc/stSnL8C1wfhzzFDPOnaFhi8x/T9zci3Awn/6RYhYQvCFxslMBdZ
	 GAIqqgIFvSrWYtyAOjH4pDhSUmEoixBbF9cbDUyeLTCUKxzEAFgPQ4rW8w3DV5QsvU686
	 K+jFmBiaRYFcTQQNYyG1NZayoosnLiPcDrGOrL5/AdyO5gJPrMnXLr0mFm0bYV4DATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=sG1QrvdffkfdbP1H+XXI0OQ/8EIo2VEUbgqFW+srKb+4azlwZxiwxMpqeCgKMfCm6Dkr
	 0YKqLflYHGmgosavOKRO5W2PDjbsg0FFrCM/ZGIcwxefcAuuJnyuJnvC+sH8cN6iknlY6
	 k2HijZ5457SbJln92f7YyGLLDOWv8cCoQujT3ZgaLzSM6JjoRao+9b0RVrhrLMFzj9Fik
	 bqJ7NGCSDXU3sM6dWG2VCG1XHeFbXHp2tkfaCHLUUYo1baCEKYKo4iHSihZL4S0iOf+ek
	 g5nXnJQ+3kTmgr8aj2NcITBSc4C86iQ9TQP6PrCa412wqkLv9oMH1ZadGxcC4Wt+gfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28FC606A327
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28FC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f01f296937so5113185ad.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=Ia0RLItR/lbbs+PATkdG0t7ouetvmGK2dFSOKDavthS2Ejv+kh/TRUX08GivtjVTcb
         /gWUJf7t4YBgYQY7f9JHjt03UkGxNNyc6U+ptVoMwaEyLhrQ30EwpCHrrASIJ1BBCZLF
         TC023GdR3h9OKJBmK6IDrYpcYiiCF0AxpDh9rf1basASWfCUWG2yBvp2TLNl7vAg5rd4
         Z3OXdZ/4xmnSEC+zVT2DSW35S31Qo4l0UJ8BpnEOj99x/W7OxgyoStXKZlarEJt4YBgU
         9TMyfpfarsdgUL2J+wXsJ3TRGbF+6q23/4HTvLMzGBixN9xzPiiZxJEx2jhC2wUaUphX
         3V1Q==
X-Forwarded-Encrypted: i=1; AL+hErGOOIRBILQUddw1gfZ0ctzKJIghgc1nVrnPNOE+HjilsfiOSTMWtp0lCUKEhqtCniu5skgoVyCW/Nj44Qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrO9Xc7DB24dRTc6YCHlUe0l+eDAg7Z+oWhv6H16KSTsDWOJet
	/GED/f5MWoOTBOtP0iqzk15gWxd8/bv86NX2LYXozwMS9OMC7kM95b/Pa0dtdNbkh8w=
X-Gm-Gg: AZFdTZeRjS9Uu8FJ+eAPmVR8MfNVcRxRFhLBkLbRyTPGJjdjKlyV7DeqM1GBv9VVmqS
	pI/jDWr5/c7m+15e8TYzMSq4wPhNrv5OkMnam0Z+pM5RK9qo1ZniokIFpHCeahqPGvNhW6hwCvG
	0Az7L1VmU0zLHKD9f+Yy3ay6uW+729rTKXjljvWhQyKQarTgpPBW5EHIXX85VBl54iCZ9s4WxGG
	GGwPimgF8UBuCWpzI+eUljgFmaODoFmOPlQ6oCWqcrAwHPX83FXlXYn4gsFMhWBESkW9qKHexqK
	yqgy3E4Vjb3oyCHaoQW71O013H/yhYNh8dmzNy3vi5TXp4/NJAYJbrmG2PEeilo3AsPEAKMZ+wS
	bSIo58XhsVdSbPSmf1jRDJFV/D+HFMXTsfoZXCEAGw4ROwv6oBB2eYBOvUtwbwxt+xEQ2R693Ve
	N7e8HZyEmWJKC0+RWYXSUnWk/+wfPxr+TbDYmGtVdo6WPJ/RCe3iPj8hFMrz8NChcCIjn19xsE5
	4EeBXoOEnc0W4qSApCoc2SAjG45ZsIG6x5a60mJun/QmZW9XpglU0tLLFP0bPJjqoVf2MZTDRxi
	HNhUQ8X0vLZtgD50DfoyT1wOcSUA7Fvyl5drb2PN3bF8bvXTy6rkciC4/00EXtuzg0FicYG/zI9
	st9te7T/y/YozolRBEeHC+5CA/ngPiY1J3L5YGkRkYm4NYQHt
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
