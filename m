Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679168;
	b=05SYOcQktPher82FwTr1kkUk3SGilM32H/PCOvTsnUk3G3MGEvhZWP23J0E0ay4k3EIl
	 gboz/nbjJVVyJrw66YW3T+ULwmf8uWJEbO9usG2gV+0yQmnDcwNU4chaByQImx69EkoNf
	 n6fe18uewIOAzFQMj4aNF8aT1mX0uH/bpD9hLxeB0IuYxTmiCzkBAjGxwjjqHtgUuFmqu
	 tqW6ShwTasS6/aTDuvH0/JomMkhrVba0fhBPy99xFRnXGTA50/8yyycuy96So1rM6yaaP
	 +nXyF3K8GhfXd+J8naage64XapUWv2VmPThXd+xUYFR2t9avAK6TjAPV/Wj5CKLsOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WhkU5eq7WofVkuiQsae71Zxmc30bVDxgJGiHJ4i/1Bs=;
	b=OCvM2kMwxmSsKDpBQ1mIH4qu8W+5LdiocTbFIM+tc6NO0uPNAJ9pgeg0OrS+UL/GrGmj
	 xq8bOXGxN8Ptoseeo/C1t2L3Wr5XKjK4ZupCuiXLkmp5alX7xdoa26J84SfpLv4tlgEgx
	 aOt9iLmPmqDPUIROwJzJQ8dYGofQlasXFZoEk3F3c5q1+ED4WhjL0iIrTGRVChrcHad1W
	 5TXSk1R7/QrjEZHe0q96rCRyv2jU/tsuk3LGsIkxQvU8YjKePXsNEgOpJ9qLwGJ9oohIW
	 iFZFyzs7BpkbkFz+OXVou/YzwaAAe6FvttVfLoOpwONVHg9vnFYC728bi7wCL2Z2BFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XgoUBapt;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCBB606A32F
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XgoUBapt
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4432749c88.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679167; x=1797283967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhkU5eq7WofVkuiQsae71Zxmc30bVDxgJGiHJ4i/1Bs=;
        b=XgoUBaptBP6XBWq2EgC9Sb47hM0WfrngC901KM/MOQjYSnmHUFrVeqoBSlZGKwyKs4
         nTs1VAa+xpX8loS9H9VSTkCSNQeHtysG+XGi+7WZOppkerPPR/YWI0NHAntC6VxZ3ZVZ
         Ms4du1NZzwYiBOrCe18U5I3IUt1dky9eO2orWrK28m/W/L6DSyqV1CEeNdv7d6vxHZi9
         OY3v4Wm+68sCMHukex3q/QEeP5BfA/NRuj8Yl1vBjf6Jv/huMyo19sz3dROWGhF3ieEa
         drEgTBJetkZOYKB8/bAXu8r3sCOrOFyxuGQZya3FQ/9GOwK4702KoStO/GOY0W4mKJrW
         blJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679167; x=1797283967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhkU5eq7WofVkuiQsae71Zxmc30bVDxgJGiHJ4i/1Bs=;
        b=TI15cqG1MZXYjCOofWFY3Nc8x4/hSJlCwKHgPnQcYPELjPGberFRMsGtL2sac372s9
         2zkmUNkuAYQXRppzIEY5UEAFnGYncFU2MO/KThhg/igRyMy+o7Nk9JlpkqoHZ83/Gz6e
         CE/atK0oJRKdwWdqLiBXN0Cssb0Gzyre2sXZRHOYgi+fIfsMl4vaQ4IKrawAoPfgNC09
         JioNWxCIxcidtLzxnoEyD8fQVNvDBLFDBUZe6PH+NQvEmdKhx82tjvKY16WPU9ddIGA9
         L1Si21T3OraxpyEd9EXSAz8ITz/oy/VmxYpqA2Qy5jc3oejgaC88qcO6jI+CmLC5w4Ci
         67DQ==
X-Forwarded-Encrypted: i=1; AL+hErEmQwIstC0ez3Wkjf+jW4SByRJ6n7dMfm97N9qMB/uLTtNjmAiNs7JA09jsJCAPqzwzjQdlJvvVEN8QTJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2xnI8hfnL/a7LJngXTYkPlkC77RRx5P48kBGhjNbuPgdLo0db
	AUB6er/zhh0rE/HJgWsjCHZSrotMycvUBYJ/Dtst06EoF2uxoy9XEPsn9dUoYrRMzW8=
X-Gm-Gg: AZFdTZeNgucfbjjGwE2Z1YFQPWor52cXxyK5Oqy6du04rWOenTuwVpJtXAoMKkYqD5x
	+n3p+aMcWMuLaJmTQ44S0gK4h5aA6kUy6PgDnQWOcyGUxgUOmXbaRArGhQYIoASYCfnm+JNwCXY
	I8FmVimpmFwZfh0xrZfN7sllxVnOF2UvC7uzfLzEjafgAdbexBiKaZr1QHSfFcFnC+7OGPQr+Lo
	Thvn0UeDb+y7RqhuCEK8JSd6GBYW0rqQD5G9EPv4Z2V5z5qH6VkYYSagQ6zdbFSWfGcM+TMqWCH
	M62D/3otE1c464B5/m/SwFIUdvUQLk+bQ++MQ7bd4Nhy7FiU+LjzvKAfi4rqPs/s/vnLaeHBCLx
	IDAHGafH/OSNm/2gaKutxs7PvaohKBxrkMgLkq/hIfk7nKT6q7g8HeU6guoL7Q6DfoMAD8sJ2Gm
	/256O1y1C6Cdabwk7GNygLOd0gW7uJASRGlm51c7rINUknV6hThr7I7vh/ci8q9il2XcTm0JNOK
	ktKTJyAL+ce6mWtwLOgmJAWqT+XG8aRZ6wn6id9YJXZ1WoZYU8IeeY8NpzuUQC3uxwaVeCxybUb
	90tjLk9763mtS/jbu3MiRgckfmdS+CnmcMHoHnX42TlojRRP6HaulKkaxGJG0Do8PwjkN+6r0fy
	2aaNNWPkcrUBasb0oX1E3ABvxUpiWalsFQ3rPGK08D6JlQaJJp4rfaayGP8g+5fyrmKo/pA==
X-Received: by 2002:a05:7300:f797:b0:386:636f:c25e with SMTP id 5a478bee46e88-3875215507bmr10797500eec.12.1796679167443;
        Mon, 07 Dec 2026 13:32:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:42 -0700
Subject: [PATCH 4/6] tty: set FMODE_NOWAIT on tty files
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-tty-v1-4-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-serial@vger.kernel.org
X-Mailer: b4 0.15.2

With the read and write paths honoring IOCB_NOWAIT, allow callers to
use it. This lets RWF_NOWAIT through, and io_uring can attempt tty
reads and writes inline and rely on poll for retries, rather than
punting every one of them to io-wq.

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/tty/pty.c    | 1 +
 drivers/tty/tty_io.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
index 9a37008c4e91..97224474c2e7 100644
--- a/drivers/tty/pty.c
+++ b/drivers/tty/pty.c
@@ -770,6 +770,7 @@ static int ptmx_open(struct inode *inode, struct file *filp)
 	int index;
 
 	nonseekable_open(inode, filp);
+	filp->f_mode |= FMODE_NOWAIT;
 
 	/* We refuse fsnotify events on ptmx, since it's a shared resource */
 	file_set_fsnotify_mode(filp, FMODE_NONOTIFY);
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 76ecc1a44177..fe57b6348559 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2047,6 +2047,7 @@ static int tty_open(struct inode *inode, struct file *filp)
 	unsigned saved_flags = filp->f_flags;
 
 	nonseekable_open(inode, filp);
+	filp->f_mode |= FMODE_NOWAIT;
 
 retry_open:
 	retval = tty_alloc_file(filp);

-- 
2.55.0

