Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321652;
	b=ZJlqOqjLNaVC9JLKECZ3sIj9Hd/JjlSvsLJgkHCo3p1orR2Fpko5o8FC09I6h9gQgmVJ
	 U9nbsNDQAyfPNuv8DsuhQf1pK7Cgb74UZTzNbuTSDgEyPWSaXQ0wcQlsMoxE6M2ovW26V
	 3gfkgPOTfEhnIUmLvRLLXNn2Ay3dhMYlxZ6y2eMXEttYqKhgz1Q3+gsHeA4KURoqdcDCQ
	 Nq30knh1TPDhDFeGUTmxeyvuWlFLVZTE+BV3BHufJ3F2eSWlfgvSetBLeuqZo0X0OeIpX
	 Q+b3i47iSjTx+hiOMU8xZs16KtHN3l+I65G++WElvbCG1tftt2mdFoMtUYPV5XMZCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
	b=niPqy+vjR4miHRModciy74vM4eT1n7IkmYFB+W3POSBV/OdYLq7hRHGIYKgnrqys0SHF
	 S6NO+RkDckj5Ky3mn/gs9+NivRVZ254KtIe5a53y5Cu/iOcB5g3xITmLjSBx8KSjwt+tP
	 BwiY7B4ogAbOJql114XNwyifCLuaQcJ8qoSZ/X+hn+d/MCKxjJR4vMlN0y0MFzmx3MHaS
	 z/F0ORNDtfxZEnySkj1BsCquaqrwFgOfSGPuEWDyu+FfqxJHswiPOlBstvfD1ZPl1Q9PV
	 8s8YzhCtdRRo/HMJbFwpxUp96PQKVXd69uYKd++mtebaapDwen3nkHi7ro449qKxxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJPee5u2;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D663606A682
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D663606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJPee5u2
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dff9910beso55790eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321651; x=1797926451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
        b=wJPee5u2c4GvAJafbJXt9tjzWB0euqbchJfbve3oH/ydSzsuH4HjEcfXJREwS5JyKG
         lPNQyOmLwYVhGSv2UzOfQfLRRff7piYCcyKgO1u/qXaUJKxxzp/7tedTFCmwyEbr7r7r
         z622lpCLDKqA504hWc1SGwkC8i+FRtsMf1mAKLEZGjAlkdNj4V6Vn/0jUiETU9S/s+5u
         HLCywbdeh7WBbtDlUEoBi5c6cLCw31ZlLVpfxpqytwqi+fy1f4TyLJa+W4IG2gsM3q3B
         3sNvRLFBi6mo1NPHjf020R/eYXTOOr0gzVVNioeB9i0fr9eigGG2XJ32hf1VVznUdUTM
         7XMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321651; x=1797926451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNEQ38t3+pVWnlqfPDT3BijuBMfEUO/JQwzcP+AjGXU=;
        b=FBGBtU9o4iNeZByodbubXZqzOB/eVv/Fb228OwThFNUSfEXxsVU1fa8hE/9hJH1Jpp
         gFJz8a40/+eVQ01kS/GNZGKm8PeqqZxr9RQuZbx472BuYXY/A/JV7ABzP7tEHQ8uE/ou
         bGkmTZSzE7DEOV1xkgxaYzRZd6/Z4ISU7Kbt2dn7e/9rG8Qm4o5VjzN6GMX+L8an0hGY
         3jcOtBd0xmiIfcD+h5U4deZtfH9Ed6OmyOYrR2XIPPDf0IXMrze/HVzgbtgVvwBmJt3x
         L9O8wTSD4cOefTtn75QXilpXCtR/hSNMmnSyqkrj15OynXQW2mHgIteN0Xb0rwZCYbuz
         Utgg==
X-Gm-Message-State: APuU4Z8B6ottpwTfkjNaMs7TelWKUauUV3GdvNHfnYGNNPae6V/5j1pG
	kt6H3exev2+NPBB1nG6bmNHVThsXMdHByaVMXPnCCZ5She6W9JULn7RG
X-Gm-Gg: AZFdTZcYsgwfDvRvTrURlZnZ52wLXg8BwaC1Zsphc4jljBa5khNJXGAj7z0vUfShswp
	0l8nqvukUzJo/vToQlxjrR8rbOLuLHp/ggyN2FDEdammJ+e62UuEuY/IVu4DF7WA23TWRJE0t4+
	7nYrYXDhRztT7ZsmZbsnVyfPrGjKCEA2rI1cZE6hfxS0gundQD2Ybn2KQDOfhGY+5c4hH7G3Af5
	pivGD/0ECdvCmv1cK+8hloVH9ML2Qdhlo6GfXkCu/jD2zD0orwq8lUoLY+BL5ZOAtVvTWHxI14L
	kpZ7XLF7u1KhhR7eM07LSJInBAZg+O6/DalJw4ZVPJ0iVI8M3xwd+wFOrmQqpD9vziL3TXRCqqB
	spwnpbEXyEy231+djTSRHVuhYnuwSqRnvoxQnI0jrYhQMXKJEva+RSjhe7mgoWvzrcxJgOIxqUF
	cGMPTcluEWDdokuAwmBaYH6sfpEwkGghxBMDs/wRuPfMTYl4Q5ZBAY3gr+G83XUqWfLlLxzKmXw
	mMGgDYElaOYKTyW0suKszNZuRSPmLbQSoqrTmTHtHY2DG+hWrrQBc/0aDIqnN4NxedUmrl5Najl
	QMTzxRtHEftEcNZrkoy72OoZGE/c7gAkfn7zvALoWilHkIATpONdvu42icG2XVxV/FCNg3GOG0j
	gBYkyCaRiePfpmlcc9BbTXwaPJ9UOxRMdziesgjmOrYjUlbBrUVjwvfuBTAES+WJiV/eRiuuNRx
	akBubNRvM9g/nSAaipJYDb/ikEYb0JcsbQwfOA6Ha0HjYp4sgPpQSeOlj8CAglyCDVunD53glhS
	p3leA==
X-Received: by 2002:a05:6820:16a4:b0:71c:2189:a83 with SMTP id 006d021491bc7-71c62364c0dmr8461962eaf.31.1797321651380;
        Tue, 15 Dec 2026 00:00:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:32 -0700
Subject: [PATCH 07/16] serial: 8250: account for partial receive DMA
 delivery to TTY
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-7-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

tty_insert_flip_string() can accept fewer bytes than requested when the
flip buffer cannot grow. The DMA receive path advances past the entire
range regardless, but does not record that some bytes were dropped.

Increase buf_overrun by the number of bytes the flip buffer rejected, as
the PIO receive path does for each failed character insertion. Keep rx
accounting for bytes received from hardware and do not retry data after
the DMA buffer has been released.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..aadae19f6c1a 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -44,7 +44,7 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 	struct tty_port		*tty_port = &p->port.state->port;
 	struct dma_tx_state	state;
 	enum dma_status		dma_status;
-	int			count;
+	int			count, copied;
 
 	/*
 	 * New DMA Rx can be started during the completion handler before it
@@ -57,7 +57,8 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 
 	count = dma->rx_size - state.residue;
 
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	p->port.icount.buf_overrun += count - copied;
 	p->port.icount.rx += count;
 	dma->rx_running = 0;
 

-- 
2.53.0

