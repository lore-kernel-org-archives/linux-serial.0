Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511466;
	b=NUIX2ASCSdp/Qoo4vWs1jDckmDMkKsk2/3M9UbpzaqVoF6vznBmaKoPpxGvpgWkbDpFu
	 eOS8JDJqj551Csvs1f3pfqwLcrtBjiJcIlDV3nHCJcnlq4vJXwo5FVQFi3R0rQdYFrKa/
	 0Mn8usWmqbMFMmsztp91vz0TxqSH8QGJXdxHGNnVwH88Z9kSWK/rY6T075GuaNN+9GetN
	 LszogYt/R3sp0I0oCfAzGxCUwCp5EnpFKFu1RyUb9Y2MBXGLECwzCKqDsYu944RyNW/NS
	 LsZ2xY3GH4kR1I8u8RO0DzGQVM+0dAgwGawxv7Mm4soDPZg86gQCNR1/+IRbpnqq8dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=jzHDegZTvFmiFq84mu52dUj9a2L6e/F1KxhfVZmIJ+/gT+iiWgD5l1kaqyCSeD21if2D
	 d/czeusJvT98DmI82U3rIyP6gT4OB5TFKC4F4/iNrf0rKdbQjK/evgNriPbFZuDrANXD/
	 Z7JNMsdOzXDkKWQ+wNBcWy4x9w1duq8+Ih+QUj8cH/o+k09/WmxpBCLhliZdfU+Phgqmg
	 WMOdpcTGKHNRk3zLY/YEs95Wduv+9f1EYZKCU7vkqysOKxhKE9TRpjmvU6wwVsYu1Vn1N
	 e01A+gfRz/RT2DtVnpIxq1H6I2Trh4z9yZeiCVAc21zJxo4TTUHXV83Bdvy8i6/MLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E43606A323
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 12:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E43606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5824dae3648so1197006b6e.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 04:44:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511464; x=1798116264;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=MCpigJRtk0D/jRpRfjHWSdmu3cA/LiQrqKv8glNiApMFa7Lk3L1RLycydoGnjnI2Ch
         BGGRfbvdkVF2T2NI8qksRDbwhAjz74mi4zvq6AfmT438Vb2r+CUdVBcr1Ne3I56ZwSbb
         U6ULkWGC84hyMPfnA1j911aYSY/5ZgG9SlUlj5tmIrdG6cWNgx9Ynktnfh8bgacOkT0Y
         lj9Ib5ISCdpZp5uXGgmGSwhzS/+UiE6MRWGCSiRZ1Wt7LPZboxQVQ/IF4hNzHsl+I1xk
         4fVSKs5HhUJRBj/3cUTijcrhgz/RLeN26YpGzYwXs8UBRL8ksWhcF2RlNvYhSzQoneRJ
         5Z+w==
X-Forwarded-Encrypted: i=1; AL+hErEIbq9aOEgquFE1U5V9JClW7Sha6BETr3w0FZHLrjtkbOPEeGuqgZb0FnSuD0JCaK65rUUW8jZGYOlbXkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF37qNoz7BOlthWooKkSqDazKMSSWRr169vaUGdZ2SPyrcOVsL0
	Tf6yZ2XQxpBvJIDwuEPMpZn6I/+4YVEdRTyWYTHsqSLZFmLzMh3KePbkmgrvfb9APf2eAMkYLws
	aBNc+nXy5XlHAGnk8jhZVugSOqIm0lVNR6sVC7046+uFBfYwMJAHLFhYIxz8=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5396:b0:546:306d:45eb with SMTP id
 5614622812f47-58253934882mr1941638b6e.35.1797511464691; Thu, 17 Dec 2026
 04:44:24 -0800 (PST)
Date: Thu, 17 Dec 2026 04:44:24 -0800
In-Reply-To: <6ada0534.d964d378.2dbccc.0041.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23d928.85da8077.280ac3.0009.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in __stop_tty / pty_write_room (13)
From: syzbot <syzbot+b80089f747a307017a6c@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, jirislaby@kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
