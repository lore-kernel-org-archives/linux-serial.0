Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292595;
	b=1S8K4C4oS8sKgIrcYSjrawz1b6N9x+9yivrcTu6bQGFnbLgpRobNEfu9quSI86HowJ6+
	 htxo06cLFb34/nc5m7KdcWJtv+VcOI06rvtWBNAXVpiJlc/6Cj7hoOkvafR0ihs7AOOk7
	 zKLDKv/6grHFSif8AYJKbyn8oHa5Qs7tO/juE9m+9FlsHN6Dhimb9JodmX9KfIsA8quZo
	 vFMgRzKS8Q3N297eE0rQJ75ypOyYQMQTCGML19vI4vRhm6YoRgC/QtFYddSDUeqMiLTV3
	 g4vurEEyqzggB8U4j894APTaVwI74cUvQCvATzYauFAPmcXK+uurLQlS+cK1O//CKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CKR9vVDpcqXoE1sMQTz+Cqo8JuanzXlIGdvecP8a1zA=;
	b=xOMlu1Y+XVVJSjhoSg+oJxrzFqifs7qJPrFMzTecmZ8kHZSOulaeqrjyzsSKMQwoHlzt
	 +AKVy3dRbxqrNSc0F6W6xko6BpXfNQC8E0wOFDJ1VsTZGTATvcmQlPKMZETl7NXUQTslT
	 utuihKkWdoHKvJFCu5VzOJIJz2eS/FItm5Utym5wRIOCkptr+ga561bZ1a4J+y3x/Vt2y
	 2Tgp8+zZbPPOkasvOQ0/518MN5X8VVTbztxz6OrB/FMp47+azEGUjs7Fd5808YIONOP+r
	 pgW+MutcLVpfqTDR9ZLIyd6eM8IQIV/uxgQ4N7dam4fmSZhCwQgkp7szYdi4OkEGQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="U/3vGF4L";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1623606A32F
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 23:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1623606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=U/3vGF4L
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f3f8e00920so1094775ad.1
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 15:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292594; x=1797897394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKR9vVDpcqXoE1sMQTz+Cqo8JuanzXlIGdvecP8a1zA=;
        b=U/3vGF4LEx5Tnw0YHZUdX0TD0+Bzqlc2J6EUzhHufAyENQB3LpN0sUPPVALUIvfX3X
         Rz8Lfj+eZzuhKNtANIQIVGZidatrCO7K2Olv/WCetXvMdIsgY74trynYucrMRjfG2G6s
         AKtV6BddBiyTbDmUMEc1wsv9q1S6OyCujcfpup2hXwVCyJdtNp1pyUXKLnCO5b/VnUUI
         HxZVQ3NCMqwsPd8g4m8dcLns9oKaVn3LuAMyu1W3U6wY/rhXt8gmq+splzD3tWvqkH8R
         RDWVBWWBi3JxEXMS7j81ExVX8nIpx21vRL+Kkkdl5GG0AixssAe+Pk741+mY/MOnSPiN
         Ksrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292594; x=1797897394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKR9vVDpcqXoE1sMQTz+Cqo8JuanzXlIGdvecP8a1zA=;
        b=Nx8/Mqou0PsdxupXgLVMGyhfRg/J1aZ45ssujHlbpJ8RuOmZ5m7dL7O25OugVVHtXx
         Iq3zshzbOdYOwx7umIlZRr8gwiFzoM5Okc0deoQdqbgDcE7BEAAdfQw2S9+9cw/dkVpU
         jrc2KP63AaeH4e04TOcoy/++r+PYwoXw13RTSLdegkH5hfsTvmhgQ+RPboMAq1q+Gaag
         qU4DRyxFoJkIBfO4OLPLF0pL/yABMyHb+EDP3b2NF1OrOzi3C0a1bTLkzIDU6vGzcDRr
         v1D0Srl6yEaEsqfApPL+0fgL5OrWvP5D5Rbuz/bltJ1Ot++PcoL9b8sAWx49PkXIg9bm
         wq6Q==
X-Forwarded-Encrypted: i=1; AL+hErF3chTlCr0gQHKgpodbn3eZTL2b99PYCUYkXy+sSMqCLNa6e7eO/kFDzuRsDpMwFJTieB03ecGmDv9eUzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkWgKTgrS5NPH9UkSQBfI2kBYKMr3olMf+g8W6p2VHLEScUKm8
	2djn8eOA30SNb76zNknB/Xb+ouAZoiRIRCj42oUA4G2EVCHvi814uH549a433msqAik=
X-Gm-Gg: AZFdTZen18VKwm/oOgxVQzCiS3a8zYl9fmYXHgPy01ZQJRKKimez3Qro6Ge0J/hqKt/
	RFpFrdH1ZUpbK0KlRZ6iKNQG5V7+n7T94gcW+rXtj9YnyzWkkX5iGKg5ucJ6hA/m/ja14ZsEyzq
	zvXgEO040+aKdYLaobtxh5POoVaKwEku7B29LRLGsW2JEYrQXw9AuUUp9OCluiIcfAT+PvNjUkI
	qyK1IWomgXgpVZ7GcGmejPO7pFfJlgDo+VylDpGxeBNs9hmLwyMJGT7zRO7sRA6crH2iG4MZIac
	dPnTi63mZ4E4x2SHagOsrNb4clkKiuNOd+m5b4Ipdo//WM1TR7WBW4kp+Ru7Pb7Nj9K371MtWJp
	IJQSij0a7sJkI2bflLVslJEYAPlHx6RI7cxLiajXLsByPj4Kz4t/N7sOTT+2KebWXBjJDuvYnHB
	91hbkpuhoqIrLbyw+OeOwG/v7w/ZZW2g0Q0FDRBbFR75K4V+qvvd+yHjJjcxoy6AuTOH0r1OPxF
	ZrdiBBXgvI2g/Z3UWASesP2RISYAkJ+VyzqwkLPeoJl7gfdr7yQCX84/2a/piJJIc4C/ohzd7oX
	6wy69FpL7ERzr8WUU6cdZuymFm/YGljNAZL8vHAM5tN/S1x6AuUQ4oLQHb+082HwTqsoEJ70mSB
	mpoBCgx7VOjlT6rGnA+g0N2ZJnw9ykPl/N1kwtIsoZxTaP85T76Dr+wSpduYpFnnvoHobtA==
X-Received: by 2002:a17:902:cccd:b0:2ea:238c:4cfd with SMTP id d9443c01a7336-2f504129eaamr3280375ad.25.1797292594123;
        Mon, 14 Dec 2026 15:56:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:28 -0700
Subject: [PATCH v3 4/6] tty: set FMODE_NOWAIT on tty files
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
Message-Id: <20261214-nowait-tty-v3-4-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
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

The VT console is left out. Its write takes the console lock, which
others can hold for a long time.

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/tty/pty.c    | 1 +
 drivers/tty/tty_io.c | 1 +
 drivers/tty/vt/vt.c  | 3 +++
 3 files changed, 5 insertions(+)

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
diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index 6a6eb8b2a6de..96c8809579d3 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -3893,6 +3893,9 @@ static int con_install(struct tty_driver *driver, struct tty_struct *tty)
 static int con_open(struct tty_struct *tty, struct file *filp)
 {
 	/* everything done in install */
+
+	/* a write takes the console lock, which can be held for a long time */
+	filp->f_mode &= ~FMODE_NOWAIT;
 	return 0;
 }
 

-- 
2.55.0

