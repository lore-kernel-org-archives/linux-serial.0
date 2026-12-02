Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199515;
	b=pYvg5nHPmWzy2S/dAFmS3Fr7WjVV2reCBCncf3wmAJNiucoDsZjjrDIrlLLKBQDVVrT7
	 MA44mjETJRiYCUZ2Wz1mtec2qSTAyVfEg+t70WWb4wY7MsJaPTScyoq1sVe1GqNPBXfNm
	 pzwyiBe+rKtWglrQKD2QHx3Yz3T0Cs1E51MI9LSBXRI5b7NLx1mqLGRkK93fQuXff8jQb
	 iT3h8uArVEMnUSBWdNo95BFi8VwLIdLa6w7gOHy4cO626IXqc6olNWyQlHgJZqSCIzv3b
	 dNzDeOLOVDnCzWXB5IPWPU3fSgCwe03SxsvHmWGKsiC5KX3SMKE8ek7FmjdAu7JC3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
	b=DKGEC+EJRXMS7GPMNgBfZRlrd/c6s9r1qtF+/i5sYwMkyQklQ3QH7XUoKFIiPfaqTK+w
	 P8/HGHV9lRXIlqi0KmW4WgAeJEam/iKfoRhPWudMXTzgSFVsHOGw/fpL9IGRShjepzDPe
	 a4jbkEKs1fACCo/L8qOodsIb9hzTup2CG654KT8FEfLqcPWRqgg4/bg5TKWsnoroAmQUV
	 phFHJ6sa7cBKjG3AUfwHeJuRtFC+HdNDLlZN2jQ8VfVXLFmwa5vQGvkI8SO6ZLjIYjCCw
	 vlWBzceMlSWiB+UUCFEebk1LF5xN3Ergsfx9XoScoqPWeSwME1kCAQGfWBnPZidE8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=cmXkKDt4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A0F606A323
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 08:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A0F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=cmXkKDt4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3861d608cdcso1741732eec.3
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 00:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796199514; x=1796804314; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
        b=cmXkKDt4fweUMgN1cWViwT1RumLbnsh1GjgSBV4nNje3RkS450FTh4kcgY3BE46Wmp
         nSO8f9BZLwvoztfxYk9Qguob1QwMjlsMTzg3a9ehETC+pNQxM6bD+ffUzMiUPROAIJEE
         RA+LT9PjTH6r3FvpUTjFpQ6IuGnfD0KGOHyUbDC0nmuWkCiMIWFdkF2wAZ0i1605PXxS
         PeZa8LBt/xAYCUunbd0i2ZdSW7PQnc+KvjPS24EY4GfZorzjh7JeKa9mh2Rrj+oLKTMQ
         Hm09K92oBa1V1XEod+VYAYKEMTBeuxs3CIpJJ++MBum2K/p85JhOAD3v5tByTTkoNDWw
         pJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199514; x=1796804314;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
        b=R6dhz/4sNTBQLCk978MzABp9vSDQ/HXaPHLQ/BnYXFENZmqr2t+C3YeoNjJsHuParm
         pFqgWd1qsk92V8qKTG0YHxpIfxChchxHz6nQb2DjrSlZZD2ko+RVEMTenv50TQpsXLp8
         VM27zQHb+LMYa79AoW54BnTiLhPsEuaB5oiCHqyJ5HghB7eVGDnzf8b93fr5xTKQWyNX
         CRQ6MFwTbD/ag9YfHd91DBvBuZ7ymwBJca8eJAkiRzwlHOkcaL+eW21aPX3KXQABDs80
         eE3qG8eHIuZUS2tegZtLIswnvziRB6xziuEHUzoSg1HIBK/+G6e0/AcW9w3cM+Tp+HXz
         PDTw==
X-Gm-Message-State: APuU4Z/E4PXYMdy97hOl9l/jBUbPYTmU5sC3dI3Hx+a8NFRBYRwJcC8A
	ouiojRoZwaPp3JmQp7FqU7lOz+gtGcef7rPwNEI0Y2LliMAD9+y+UMhLtM+ykD6G+w==
X-Gm-Gg: AZFdTZf694Z6/NRd5ndmBAquh/KAtPSU7yGXCrDWMn5TTdmninJjWCf7TEr0RN/YJKA
	GtD5a/uV2r75afHaVbcM1o3X9nWUA5uFzljT2Sg2qtkmACHWCqsuVnS711JvVlTJB+PEz8SY1ta
	kU2RZoKDmzGAl4vRzKOgaZkHUqItg2rVv/SyPsA1TEfcOzysa81m/g+tDjO4zxlkwacPQ8WxX/m
	1FyTkfRhmWT+3VrVMPLczTbguDg/uBLH7H4YtWMwsN0V5mc8FLKV1pQc53DwHLw2YPa0wNj2enp
	fWhEbwuCxkgJhShU6GVR+jlDS3hjkOeyyY+3hMhbC/8KKeupouny6H04AVgQaQdXEKQmaitHa17
	50IDENF1d4LCbApQ0j0RUXO2b7iaRpHb+e//VsHud/hh8afqUheqSbT0QD1VALuXJzGTYfwu30c
	e3jSjusmhzOxCkx9U7zRUzzmZCyCvXLZ7lnoApBIRYMFQTQIxdNUlzdOWQ58knKUL7ZWm1NnpWy
	RWEBVB15iCeTMctg3ri+QPfc3q276I8GHi3DpXaiE2rdjqPzpV/2NlXvkE+BiENKMY5PtBNWBGm
	lE7v3qnTxo0uS2iu6bM=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr48817680eec.0.1796199513386;
        Wed, 02 Dec 2026 00:18:33 -0800 (PST)
Received: from 06-sysrq-toggle-double-register.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm103400831eec.8.2026.12.02.00.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:18:32 -0800 (PST)
Message-ID: <6b0fd458.e5646aef.135df4.76b7@mx.google.com>
Date: Wed, 02 Dec 2026 00:18:32 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Subject: [BUG] tty: sysrq: duplicate input handler registration on v7.4-rc5
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

On Linux v7.4-rc5 (fe6ff8d5d675), we observed duplicate entries for
the SysRq input handler on a defconfig-based x86_64 guest. In each
trial, we updated kernel.sysrq and checked /proc/bus/input/handlers
for exactly one SysRq entry. With concurrent updates, the handler
appeared 60 times in one listing after 98 trials. Updating kernel.sysrq
requires root in the initial user namespace.

Our reading of drivers/tty/sysrq.c is that sysrq_toggle_support() can
register the static handler twice because the enable-state check and
registration are not serialized. Does that match your understanding of
the failure?

A debug build with DEBUG_LIST and BUG_ON_DATA_CORRUPTION stopped in
the first run. The relevant frames were:

  kernel BUG at lib/list_debug.c:37!
  RIP: 0010:__list_add_valid_or_report
   input_register_handler
   sysrq_register_handler
   sysrq_sysctl_handler

On the unmodified kernel, we ran the updates one at a time as a
control. All 3,000 trials showed exactly one handler entry. We then
tested an rc5 build that included a mutex around sysrq_toggle_support()
along with our other candidate fixes. Across 6,000 concurrent-update
trials, we saw no duplicate entries or kernel warnings. I can share
the candidate patch if useful.

Thanks,
Rahul Priolkar
