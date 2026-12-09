Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841334;
	b=PBnjP7yWocRubXwSt/fOja5lGuH0RPi04sTV4fYSXT5LZ9OQ5aTVym6XZjWMQQxAIlRl
	 SDU3M34F8cPhgTsoYMkxAYoflhYKD27CVFMB529Lh4LHYx61uRmIwSxqpsj7VKd7ax0vq
	 qFl5UFnmW6rexeVFZiRCipi9IpdcUIRfPh06GXXVAqJuD/lmAxMwhuA1bKaDNat5uT6iW
	 dGUbOk9wBkDyvK23h3AY29i/kmTcyGU8nYmiRkZPdavDO2LDbAuWEpJjznJHN0pG9PpUn
	 XdGhuqe7Xxq+ZHvprFyNDE9Zhlp6od22IKBKIMqIIj2dwH0XKxZYrjTgq3fTkjs7RWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Afl9uJebG7A7ZUQcgBsj/BFAx7DWjKji0CEiBZG68JQ=;
	b=REAoKZ/z2f9+zu4odPLBF2YZhd+YFM4TuGB/vyP4+lCkctxQC49zs8deOOU6Gz6xFuOw
	 e4GtAXdQ+UpmZ52CigTPFrORI1mwODJThN6jcQIDasFECQ0Hks/7dAoEEUfyb/WZ/vQiv
	 modpwLsDA44xsXVXXOnShpnXiDA+yPGGhvEZvEenKRw7E3X1ES6H5n/NjiwVaOqdTjupu
	 6AndG1QJVhXvH5Wv85IsgaXQYFa10tO9FInBYjcHI9ZAuicid39XJCkN6LgckNCKQK6EA
	 W5w8ggJKwfIdSNq/8nzZglFU2BeoYHxs+FKTYGiaAqYJjkvhYITIRea4U7M1SqNfW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jd1O0gmq;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CDE606A338
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 18:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CDE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jd1O0gmq
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ac798b8bbso719622eaf.1
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 10:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841333; x=1797446133; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Afl9uJebG7A7ZUQcgBsj/BFAx7DWjKji0CEiBZG68JQ=;
        b=jd1O0gmqDqIozkMbMItleW/Ua+LKlcCK7RoLUXbua+SdaJ2jAV4d7Q/sgMFq4CrYD9
         YQ/+Yed5PkbugpcrQjEmTAWO/pWwu+uoAFJs/dmoRL3aob6xpkOa3pcwDCpGyRiYG5WD
         XAF0qZoMZ/UT+SV2sYsJahJLD/J5G1iV7KrZe78oArh9DomM/Gf6IL34gt7NYnQnfFVd
         v6gIDlOxy+8AWRW3dfvySsdeo7DUY1ffvdV1aXE72my77EddPhJ4xJE1NVPcevygGogS
         PYpSYpetPILvFv2J5fgY4ZcxblfLEbG2pB1YCrRBoKfb1LyZg1N+OogbpAY5bneBMTG1
         6IPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841333; x=1797446133;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Afl9uJebG7A7ZUQcgBsj/BFAx7DWjKji0CEiBZG68JQ=;
        b=ekQWha2HMUMF1Srmzl+iGReiVjmSdOEmec8Jl0MguopKWmf+DCU5ABzBAjBXD0De5p
         PxjwDN2XNCGBTogYmIqQk2IBd28uf6sO5JL/yPuoPFvbIu2ehUlEM7LmRQcUQYxVj4pB
         ZDjeulkgoAspuyiPK8Z1kNtV9SvVW4j0aNfkcI0sgE9vJXHnTlE8mF7XAFqSz2iWZUE7
         T13LUx5tR5PLC3z42j23nlpnap20wnBygOQ6sob0T06HWsJN0sLpCuMK1fbHhdDh6mLM
         lDSsmODghZRn/pADV4pl5RhfN9peXedSi/MTu8W2h87wfSq31Xp/+phxyr618sFGVTL7
         mhVQ==
X-Forwarded-Encrypted: i=1; AL+hErEJRrz7h9QOg2ydUf3yQxlMBB5gZzRz99hadOl1z84L1BnzxQBNRQcO3JA7z7beP5ujBrVmeDtH2k/oxe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BYsAjm5wyeONDxUMAIg9PoFujmEMthCl8vtfy8lZ+dkovPAFh
	frufCcr48a9RcaOHO8YIKiPsyNMtw7VztJ6dmMWSuu0dJl2cQVG3QAVq62hsb8CR30Q=
X-Gm-Gg: AZFdTZeTwOPiKrT4+M10j14VwyvX9miGgIhSk13BN5+24uokBP3ppxglX1llICnkc9D
	39YIr7Z536Oae1nrmEzCaWWiHZjui7gTGUiVwUpI4iV0fzbIK19CQ7VrWAN+j48qQghKFiiH9hK
	uXr9TDbUcCujuzHaXBWM6Fz0v+PXMiqhASaoF23J0ftEbH81s0IWAtJn+NtOPi4bqxLqN0d9vdo
	Qz1cSLVWJcNICNoSalq4TAtzD0MDQc7r1xS0BvLLOdlDXWaq3juWn60ZdwdpC3gbH5iPwLUuvTp
	NecJNj3x0/uY9oGbDBCTmm71C0Zl6OmTrCaGFzNnWRSL/Kj4zRrc8oqjK144Dl0DuHQE0y+856D
	OHRjZYu5rEugO8B3uXVPhHc/nFcuyE8petSN5WWpTkQoOxmgoh5iZzqLofgojmKbyaRf2xH4JGt
	BMLcudhTNQkNr1BAvrjL6n2uvdMeUyfPnbjtn2/Yrssj8htjb/7Sp3iYJz5K8ppBf7qgcha3OCv
	6rjNwdo0ATNwZKTl57JIrW0AG5wfGl/4JISf0Xn2fCQzs0WVFoZtcIUHDV+LJ1PyXXErimLW409
	yZ7IFpBP09XM0yt674CS4Y+vXZs8IZyMU4GyUYS+Nv/u3myERa6/No0uwBA/FXxG3+9Jg4c8m3y
	FFIlQWw14/ybQJdpC7RyzHo+EpV7fc1ymdiAbZui27zveemw=
X-Received: by 2002:a05:6820:f021:b0:71a:eb23:a7da with SMTP id 006d021491bc7-71c29b7062dmr2928910eaf.31.1796841333209;
        Wed, 09 Dec 2026 10:35:33 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:26 -0700
Subject: [PATCH v2 4/6] tty: set FMODE_NOWAIT on tty files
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
Message-Id: <20261209-nowait-tty-v2-4-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
In-Reply-To: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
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
use it. This lets RWF_NOWAIT through, and io_uring no longer has to
check with poll before each inline attempt at a tty read or write.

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

