Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.16.19.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641595;
	b=nA/G+dCPByQxzbj31HY1IWSXb9Y+kOT/fIVWJ1CMZxYPLGrF+hrIxZ9hMPFiitJOcpsO
	 HwxuHWtllI6F5w7XYqEdpcQ3NwXTW/tBqIAgvMayRuI6/PV5JhXpssoFWKZwFB97GTK2V
	 7nW9idNZfjJPU0PbuKjdF+TcJ3ryk6JFUlQDsAd8t31YoNBc4zMaRXvum5urxPZ1gth3i
	 jqkHqsyAMWykUKDSF5mW4eQzU3D1Y+f2yfYsy7SnYO0Ncx7eilFChESRK6e+n/HU0s31B
	 UOMPTsyA9FycDOrADUCVcR7nfa0aXjF5rekzx2PnuMy/aO5QaAv7mTYrJH79LnQ4AQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641595;
	h=DMARC-Filter:Received:DKIM-Signature:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:X-Last-TLS-Session-Version;
	bh=8TfZWJFoVMJYpGEZ2X/kQ5UYYXXzW8iOT8WoxSkFbK0=;
	b=p9yPkkTxChH9O58MzpO18ZR6wQAL1Xo5OryrV1TQxwYrB5GQHI+qOP94UqJwOwcpPcVT
	 RsXUgg3O5BjjVwtBFpwj3EefLvQF7FLGTazJeZk1+SA8/WcmoCV3UynbS4C5WJw5znTvQ
	 t0thMoWPOrHzZeZVR5U171jHI/ai1j9+o/Wh7Re9eylvcQhyzAs3SEoudm0ORoZeeUSyw
	 2LSV/JgQZmzvroh6JmnpEsssw4RK+SWWGeW/9qkuBVcjFeSEORlAk0orUvehs8NrmbOgH
	 GZSiBM1bvVO2TLkuIoBzYesUhdjBPzuie9CycOomY2QJSvHQpl10j32l87rjOZZB+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uray.io;
	spf=pass smtp.mailfrom=uray.io;
	dkim=pass header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b=PG25zaHt;
	arc=none smtp.remote-ip=81.16.19.15
Received: from mail.uray.io (mail.uray.io [81.16.19.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D3D606A685;
	Wed, 30 Dec 2026 14:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D3D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uray.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uray.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b=PG25zaHt
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1211EA1F66;
	Wed, 30 Dec 2026 15:39:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uray.io; s=dkim;
	t=1798641592; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8TfZWJFoVMJYpGEZ2X/kQ5UYYXXzW8iOT8WoxSkFbK0=;
	b=PG25zaHtN4Yg/YyzCvmWn1tvpycyD5Ha7qWS9xxUyZDo1NrvSSdNEpq0WOnD0xbGxndQ6B
	QpCN8nnf9RjTYL2UrSVVbUluILlEgiuMS4QqxYLuNDdcvjNTIWLVXcHPJbCypS8yFzcOZH
	s2sSfNR51bvpSEM8KFSsPjmPjFBaRViZePEU1hUh/wpvvG6LSeoWIn7VMGqJ+wwY9NyhCp
	aCXjIUqmyieRMsL3GziBIiazH15083AoLFpKx0MTSITY9Rsi1xEmDU5ixC2iuS0s0kptpk
	/18Vqk3Hk8R4H87MHgLJC1MshmFfcFl6V55swAd5GT9awvTEypdgylKZSGQWvg==
Date: Wed, 30 Dec 2026 14:39:51 +0000
Message-ID: <179864159135.270552.9106120588161656140@uray.io>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
From: Michael Uray <code@uray.io>
To: Nicolas Thibert <nithibert@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, Heiko Schocher <hs@denx.de>,
 stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
In-Reply-To: <20261230083304.1393-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
 <179856777125.3973996.965430780445936474@uray.io>
 <20261230083304.1393-1-nithibert@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3

Hi Nicolas,

Thanks, that helped. I was wrong to blame the board for most of the
misses. All tests below ran on 6.12.112 with v5 at 57600 8N1, with a
180 ms deadline.

Against the original controller, 21 of 12,000 requests missed the
deadline: 12 of 6,000 with normal scheduling and 9 of 6,000 with
chrt -f 50. 17 of them were timeouts or partial reads on a 28 s
cycle, and for those a passive USB receiver also saw the reply late,
after 176 to 208 ms. This points to slow controller replies.

I then replaced the controller with a USB RS485 adapter answering
from another router. 4 of 12,000 requests failed, without the 28 s
cycle:
- two timeouts, with tcdrain() on the board taking 212 ms (normal)
  and 269 ms (chrt -f 50)
- one complete but late read after 272 ms (chrt -f 50)
- one reply with a wrong length and CRC, cause unknown

So the board still has rare delays of its own, and chrt -f 50 did not
remove them. On a tracing build, the kernel woke a FIFO 50 task but
did not schedule it for 206 to 266 ms in six cases. Timer interrupts
continued. I reproduced this by reading uncached SquashFS data.
The stack showed XZ decompression. During one such read, I saw a
276 ms gap between UART reads. No such gap occurred on a cache hit.

DE goes low, high, low when RS485 is disabled and enabled again. I
could not verify how /RE is wired. The extra bytes are c0 00, with
either peer. An immediate tcflush(TCIFLUSH) did not remove them
(30 of 30). After waiting 5 ms and then flushing, only the 00 was
left (30 of 30). As you wrote, this path does not depend on v5.

I tested v5 on a GL-X300B with 6.12.112 and 6.18.68.

Tested-by: Michael Uray <code@uray.io>

An LLM assisted with the tests, the analysis and this reply.

Thanks,
Michael
