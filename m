Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569102;
	b=0y1F6T4RDS1f6af2tzT6+q6VcUmw0+pCrfkTEuVmUQJIxBchcLGR3Fp0DA4ZLaKkf77R
	 ABvDVPxPL/Nb7IuQhk2ofYjJZjDaSqYgsPAlhum2DC5rnNdFPEbFX0iXNUn6Y8OHJblHR
	 uaulN88bc492NUK7goF/9KgjyboxaEN1eMPwwUaYN7J4Y6LSN7AxqQJOqpNzhMv1m+2yQ
	 UEuT+FcPuH1RMOcvqn2BRt7CPrn5Mgap8i7G/hv5WakzlPWZ2njanL45ZrCaJJMBu6LRe
	 AdXPmsbT4tqrx7FTdXzwbxsEh9hc38UGiR0Pnjq1YBAe3cXCOZFtxs9acuRKkw6E1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
	b=Gk/4iLREYj4EC0z+zrb39tOcqXWWonKm6JzDnq5D4OIx/jjAC2jcLKluCpdQgbKPW5SP
	 XFtdYKrxsAYIT2hpb2Des8z+EXyL2KaC+EfFgSTMBM0Sr3bUXLO5wvsQQ7/qw6umRAgNr
	 zg+K4h6feKNUK2/pQgYyqIQr4zzqwK9LfeviXmhl1B6Js510wnFnZPvflxY2Kn4Igo8Or
	 favtwg5R7uEOoQy7v8WAjDp4uIclgqCv4fngc1V15QU3ucw58tDcMgAA0eo3HUEhQTTqX
	 IkMZrBidf+KKqNArrBkPpYvX3CER+eKYKxdljOAoQLybMkC3moa7RLV9b6w2C/L8oVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fifsjRwe;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703DD606A336
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fifsjRwe
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso24971985e9.0
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569100; x=1797173900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
        b=fifsjRwe+Wf20UDrB8vgal8S1eBgXJkEdgG1behDTk+n5Fkffcq+TpU05UGTdAMJ5p
         HkAWT7N0sMivw+3NyRlZb04RZWduWow0AybltA9gWK/An8wbxhNtQ0kqVCVrHYsLmFtj
         LDmsmafzT7wKc3SpDmj43tLrmA2VWwZkKfBMiBRluo4JZL816slWiZlbJi1TK8Txw/1F
         KwrY2QrlzMQQIEgLMzQvwf8Zc/PenCdyNV93U1xHjbdfFtYp3MF2UTQfunoInZYdnAsb
         aKiCqHV5yCM3bPz6NANHDSOO90R5lLaFlYHb1wF9wt4cCIN/rqskZYlN3r3N/oNSbMaM
         jsQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569100; x=1797173900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylL7u9TZgomYVNan7HtzN55dreeXX7S8GNIa+x+Q9TQ=;
        b=RIwUQD3drlmMFLLaug/fkEPIe5xGGLVb4ohF8Dzut+ogwfi476QM7zj5ZqSzjUYfVo
         M4kSWjhlwX0ddUnnz9VT5pQsl45+xpGSijuVtV5Bu6PqL5mFAR6UI3n+NTGuMogOrPCz
         eZfFPvst6oEDUtnS2GgTeUgzySOu7vP5pkCj1By2BIVulfHXZ/Vck8luxOLpMjcd0qWI
         ATp6pB54JON8+X63E7xBuEvsYC8X2kPUusBugr0unxZAppoEL0DPQL2O5tJgAIIhEOYP
         Tumt+KCAawMu/LQIgTNcbgKJPX/k/0BcoexBFDAmxGa3Zh0dw3UqgYNy3bch1DZE+qon
         OwZw==
X-Gm-Message-State: APuU4Z82N1TENu53DloTEGdw5iRNT8HaQn4SQefajSsPDnL/28N9Ybf+
	cu4KHE8EvMGfXjc4Nrel4DpAmu2Hbz4iiipa3GNakqNCTPpOKYKugvZg
X-Gm-Gg: AZFdTZfsID2IKdWltJ7ELDoBktB839NHhJ5+RZA9+nGEnh0651sufpAgM5UpRMbHuDO
	e8CC/UB8HVg2OGbEGtGT4+tHNm0nC6b0ED7JOOZDwIEey6uthi5/656ZDciCXfZjJ9kyDn1EYhR
	E/rK+CqjvnDzlypUCSywKgx/jekcCYraAfWEr99/r1jmyv2mDxPlYGfIiPTRCcpayqQsvvkNA/G
	6I+rvoFMAD1N7EYJgHzytzsJ5snZxQd4IBT9T/Ms6sx7ITuWB8lloxi3zQp814Qt29UcBvuHuNT
	tX/Y2omGnMnKz3lMCvnwrpROVbS9FQl+NLEjVwDX1GddQBdPdXVyEZbxRngf/cF0M3AoWjXuajL
	SR1i21+pxNjkLNMnT8Bgqf2mHNRlYy6VSooS/wOa/dLphpDLGSW4sEdRoD9WsMwM6f0DwywAaes
	YHiAzymqI86C06sTwN4VL4CkLK7rv2S1PwTFsGYtb4n5GDzyww++uQEdD5K9XDzLPebIRsVXyiQ
	NHQ40t6h9O8MALdELiNtf13+bKqGsP35PwkkuceJPUVeEWuEYrZ5N0kmkQgxThWQCyixIYEwT0v
	Rj3MDDJT5c80v03ZFdiFDS5kor0DwHeecuBrpRfkMYc=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr170012235e9.8.1796569099755;
        Sun, 06 Dec 2026 06:58:19 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:19 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 4/8] serial: sdio_uart: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:41 +0300
Message-ID: <20261206145751.25751-5-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

The driver no longer uses struct circ_buf or any CIRC_* helpers,
so the <linux/circ_buf.h> inclusion is unneeded. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sdio_uart.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sdio_uart.c b/drivers/tty/serial/sdio_uart.c
index 705163c42972..6dc0de962aae 100644
--- a/drivers/tty/serial/sdio_uart.c
+++ b/drivers/tty/serial/sdio_uart.c
@@ -30,7 +30,6 @@
 #include <linux/seq_file.h>
 #include <linux/serial.h>
 #include <linux/serial_reg.h>
-#include <linux/circ_buf.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/kfifo.h>
-- 
2.56.1

