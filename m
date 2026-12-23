Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049214;
	b=hKYGMFisSsfhc2Xhpmmm/BE86g7SCYv//7CwP1J3D8a4cjqMDto7PB6E4cjPjDJWserZ
	 V94ZksP2CePVfUFISBcpZZy+sfJz7pVceJy5pRoLUnKLaNfIV9CUM7cuSeyJfVLR+kkn4
	 Io4Shbbg3+H6JJi3Z9Jr3brAjhHhFw98FdhcCDA88+M9h5nXw75y303wovzuc2Xg+S9K9
	 QyzjQIuw+7L8anlAOzo3MSW7ryhg+ILIjmxoI/vZd1ICIiwyqi+U7UathDaDW+sKnYVS4
	 wivYvBqPV49JKdc5m9iZm8zNoJpEfDkjqVl5QiLPkRX+hBuFjJUlJXlSTnLEEvSa5sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049214;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LG+bkKqoclHTc3PfDawJJlCltT4PYbEP2nhUlttwc8g=;
	b=0GklSyPVletUKG6quVPB1mEe092+ANBfYSNckIiWfvi6ww4hmB+Dhc/GIWFUEcpsCY+J
	 n+l+xQ+sudwQrjDKAr43dLsoZ3S7X+WFGtdJ4XYGZ+2y1loKqifmXG/VqZdeObsDy/Rm5
	 JnC1oBF+jHjJobm4DIPshJFbs2MPgJACzPXyX4yULLS7kbHZRwMp/bt0RlABZvZRgzPVZ
	 w+zT6Q43IYVIspGAHmu8JC4iTKWtDpskIqfWuCXmE8C+JWxITc4EgQfYRrIcEQRG2C3Ad
	 PCTncBqLVmSjMGVnVqM4/W3QpTFz4wLrSLAMQVKohFGnQU57IYMOEFB5P2qs6Nns/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="w99Kd/lE";
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6A4606A31A;
	Wed, 23 Dec 2026 18:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=w99Kd/lE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798049201; x=1798308401;
	bh=LG+bkKqoclHTc3PfDawJJlCltT4PYbEP2nhUlttwc8g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=w99Kd/lEo3sy6ERBuy9dO/hgHFSPgdPMvOyQPe7uprYkPAc19iNnLFv3zWTM3CdR9
	 DxnEDwH6FOdjqfk+hFFcr8k1dYZBDEYh0IcwuWM8Wy1ryhWgWqmkjHq15Tkf2y55PL
	 pMPRtSxVjKarkx1eDkQwU+9mabf4w9ptuX0ygZgUqzOajzQWCVPXBv5fD29UZ7T9NG
	 3TUHU55jhAocBpbvEC7XVH6t1/zV0YATxf9BNoR7wqlFdOAXZWVnEM5mhxsRP53w5H
	 rRRXl1ChERt5FcBq9dvTZ+LDAqQ7I5VFV19TYpfjvc1JxgKTCO9GfKYZF/Gwd3Fi/I
	 djjIuP4NIBqyw==
Date: Wed, 23 Dec 2026 18:06:32 +0000
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
From: Saga <saga-fjall@protonmail.com>
Cc: konrad.dybcio@oss.qualcomm.com, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: qcom-geni: Clear pending IRQs while suspended
Message-ID: <20261223180604.1337647-1-saga-fjall@protonmail.com>
In-Reply-To: <20261021-ack-interrupts-on-suspended-port-v1-1-2747a58ca7cb@oss.qualcomm.com>
References: <20261021-ack-interrupts-on-suspended-port-v1-1-2747a58ca7cb@oss.qualcomm.com>
Feedback-ID: 243791294:user:proton
X-Pm-Message-ID: e97966106f199b5778c6ab8d1ace02c209e40ec6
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
Content-Transfer-Encoding: quoted-printable

On Wed, 21 Oct 2026 09:19:37 +0530, Praveen Talari wrote:
> When uart_suspend_port() marks a port suspended, an interrupt may still
> be pending before TX and RX are stopped. Returning IRQ_NONE before taking
> the port lock leaves those interrupt status bits uncleared and can cause
> the interrupt to be retriggered.

I tested this on a Fairphone 6 (milos) and it fixes a Bluetooth failure
after suspend.

The Bluetooth controller (WCN6750) is on a GENI UART in DMA mode. Without
the patch, the UART interrupt sometimes storms during suspend until the
kernel disables it:

  irq 190: nobody cared (try booting with the "irqpoll" option)
  Disabling IRQ #190
  Bluetooth: hci0: command 0x0c01 tx timeout

After that, Bluetooth stays dead until a reboot.

I ran suspend/resume in a loop with rtcwake on 7.3.7 with the milos device
support patches. The same build was used with and without this patch, and
both had two upstream hci_qca fixes backported (7e0167159385 and
c81ab223fd9d):

  without this patch: failed at cycle 9
  with this patch: 1000 cycles without a failure

Three earlier runs without the patch, on the distribution kernel, failed
after 149, 202 and 421 cycles.

I did not test FIFO mode, or suspending while Bluetooth is transferring
data, so I can't say anything about the two points in the automated review.

I used Claude Opus 5.6 to investigate this, and checked the scripts and
results myself.

Tested-by: Saga <saga-fjall@protonmail.com>

