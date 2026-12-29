Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554120;
	b=peVfzkArGPASt+4gn/gPpwejzPPqBDZh/5MP+SlK8yLHlwO2VKVcOFCivkow9V6EUmPe
	 RY6MvLXa4fveE6detjX+VKkyda6f9U4YWX4eXkQTSqeyI8UxjHL1tJc/M+Yy9nJaQDT3n
	 LUrVUahckY+NchLHESi0BgBPV0pIW3W7puJov+EZu8e+RYjCOVz3h3lTRIK4CIiciLhO3
	 nZz3YTK4TNQ8mP38Q6DC1xINNf0An0TmCztleFZh4CeTa2zAgsihTdffQ8zo6G59jFh1N
	 wwsldOB+MKn/j1SHg1VHCQYa98MyWV//o9yjQCk4IjLZMDQitk9KrjJjmhMrEeLKVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
	b=YxTHALy60rCZWleauorgLVL0AZS2Mr4lmeEEyuH4lsI+lM/s2205fCrhD2YWuL3p8kUX
	 Ri/0nq8cEz+s+9OwimVQTmYjbPtVp16ODRt+KQ6EmQZSOYPENC1UnWrq4DuNy//j8HGGn
	 huT/ZIV393ErnMKlJO5yuKaIdNzJ6n/Ju6Sl6IWjavR1hagUc25rXpuMPKlhE/Xy7XPFz
	 PUyW8+xXgE0LYgVs+eal53k05i6DCQoOZPHOk08OnvnX8KNN8JVF68L3SZEd9xOOYQW50
	 oDgt+Z04S3VQUHJR8w3lWHClu+ko1YPbtnUq7fumjtWQU3pLgmcHsU4M51w8ZI+W7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A720606A31F
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 14:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A720606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCKJaLe9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so43716965e9.2
        for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 06:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554119; x=1799158919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=sCKJaLe9poOFMS0YznguhgG4rslxMf/nOUJRH72HZpmizIE3PAbgC6yYXJ9pdlS4CG
         RvQJk/tX67J7aVSKTSbX/8hR7SLM0RidRCuzDZB0Rzr81DemL6jNRaZlhJpLYjPB6Et2
         hU+QNv7X3MNL81Jtx4XH211HVpiG7SR5459xP1v57mCSZGRMNqGZb1YMkId7EO6X8liC
         tCLjULx9h6R378M2scy896EO70J9QOMYQkALWqyFGSvK8l4RkYz3UNGmMSvVPkISiMqU
         cTNc3uKFFXBMEDd7KZBiGtjeWK+1tNu2qK3KtLL9+wf9eaSdAlsJO7Z0B425TDpN56Sy
         bR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554119; x=1799158919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4N204wVLSKH7AyXYQ3rCM36behqn6MQYFi/7u7sag8=;
        b=CoE+BBHr1fuJAnRgZFpvMfx2+YFfjrnc+jNWUo6+ChSP+1oNh9b6ZUgbmvnujbEWhW
         6+DKWUWqUnh0rx3gdnGVoo4TTNhNcJK0VdQ87oY1wI4Bzenlq4Ihf5AdcjBYkcNFNAXc
         Z8SF4iIPjGUUXYP1RYTQ1Z5EdyVaLqu6+VCzK+kG7PCzItWy63vykM/ZZipyqRZ4H9Zd
         D5jcv9pYzgGzVkYiAuqu3p6y3VVrizhN1cRvQq9LfeYGBtzNyqBxSx793/0E9PnTeWC+
         ZVcpI8nyVJ3egre8HiOcA/eLh//luywXaNG3ZTpqj16Hec/WQWUvrdEmhyWA+yYzldno
         pDcQ==
X-Forwarded-Encrypted: i=1; AL+hErFs7flx760+W1uZRj5ToIbcSl2HCguf/IEEfJuTP1SMM+G9TS3RctMyorYbNtBqzi2szDWxsGcU2BtAQfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Fd8WV5zrBQRN0DiFty/05iyZFKOJjeC5K83mkwx5GLILa2NR
	ZSwMpTe3pBbACRtHwOWcB1mEbroT2f7TDxbKxbkT2Eiprt9zSTst8KKi
X-Gm-Gg: AZFdTZcsX3+823r3Wur9+cY2myYjPxQZeDY4t5hfvMKwpEqnXAZHUUlTFJ8y9q/U0t6
	DJHzwvXApt/jBGKinR8JZjH+IBmDaUsTpvygxmsujEdX8QXjfJX5BtFz48I0FNx0CBfkFALLXvP
	Ld9xfq3Hmb46iYuY8OPbh7H0S4qZu1FZWdi8fjJFKbIY5HiMmNa+4Y6tFJTLi3J6vW/WjcXt26W
	nYsQbdRWtXXcLhU3xDLrtjzanjYLuokzqAxsOl954YHLwbj18+5p87XEOF1cWiSzv7v+/Mg2n32
	IBPeDBz9XJxBhghyDAXX0d6VvZKRlCaLETpXDWIBOA+M5ERofce61DBm22IjVPFzTUY/CoDWQ4U
	kH5d/tp2P9CfjkMefo/aK86KOPuI1OBFpsF0/cNABJQ8lZaTTXpMdkg9j+zsAPaIj3xiVYh5z5V
	UM2MT572wPf8Ahcbi/OF1Uo2DHn6KR+TvxLwV8X20FvOVnjjZI69lM7uRLFCdE/Bw9q7wBAIGfu
	YUjEooTQ38fx26fOqxcY4eQtgzpo0KGOFflZ/O3ZTWIHhoFcE4+GHh3YPwCHpTfXlgOLFfAs9PZ
	AKIxBqnuIcIDZfY9Vk2WiVk9SLqQvxJpzLHUT9X7s84JO6DH0UUbRt536uiIaZMAPAMzasM9eTO
	WB+WpYKCjADVOSWOAI1GvasR8AnDsP660fPmC0kUIFmiooBlnpuj+GvtI+w9GAGSn2+CFkV6YMW
	PV7zcGijvm7klq+u5INv1e5rHVz3ZhAfZLHTA5
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr375336325e9.13.1798554118757;
        Tue, 29 Dec 2026 06:21:58 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40947614f8f.39.2026.12.29.06.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:21:57 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:21:47 +0100
Message-Id: <20261229142147.941313-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220212704.5dc4517e43a9@uray.io>
References: <20261208152059.1280771-1-nithibert@gmail.com> <20261220212704.5dc4517e43a9@uray.io>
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

Hi Michael,

Thank you for testing v4 and for the detailed report.

The Sashiko review is right: serial8250_rpm_get() reads up->capabilities
without the port lock, so v4 must not change it on a live port. I have
sent a v5 that sets UART_CAP_NOTEMT in the probe, before the port is
registered, as in your variant. Instead of setting UART_CAP_FIFO for
PORT_16550A only, it starts from the defaults of the port type through a
new helper, serial8250_type_capabilities(), so other port types keep
their defaults too. You are in Cc of v5 [1]. As the code changed, I did
not carry your Tested-by: a test of v5 on your board would be very
welcome.

On the missed deadlines with a console on the UART: I could not
reproduce them with the console on ttynull. With v5, 15000 requests out
of 15000 at 9600 8N1 were answered within 180 ms, the longest write plus
tcdrain() took 31 ms, and the direction GPIO was low after every
transaction. Your 256 ms write plus tcdrain() looks like the request
itself was held back before it left the UART, rather than a late release
of the direction line.

Thanks,
Nicolas

[1] https://lore.kernel.org/r/20261229141946.941129-1-nithibert@gmail.com
