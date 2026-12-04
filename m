Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378081;
	b=gHlj/GG2oMAVLldSuTnk9htmsRwBqRzYB89lwblsIo7C6VAnkhrgUoYVMEOQBvZUoPsF
	 8G7UrPTrKxKLLHY5R+yrgYrIyjQ91fUzoEOHKKmlwrLooMnASevk0Rk668tx/wcNwYV8/
	 NFrG+miNMPM9tasDme9ZGxGdXfW5CRAYttX22zp8YZKk/3+VA+4Tx3nQ47pJJOwPrSKYO
	 3MKSaCsZY5Mcg51m/wlFvkZefPJJJXfMPDy9W+MTtbGpn08554tK035SuguBpuyovzV10
	 o75SJcOlYZD1QTXAeMzp4H5DpoqxK2flOzIoqwXf/kq5tYW1lDl7H8u/iXOjm4Kldvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
	b=j7X/c1I8Au0TyildK0+BLKM9UWtAs4kGw2Dg3k26fyK2mGddlGKSH83EO9p2jzXXJcbk
	 xSV+h6A2rZ/Hxodsj/hpQA3cguVtlZYDdD+VkD7/bZIV4Y0TA8jXcgBgnZ1p1IeOqaxIL
	 ouXNR0aIWXtu75mUGtBsjdGK8NJMFwXddKuDSrCumI87PmcaZ90XvoJXdtHbqLhkzdasq
	 QSFlcati7/WIWR/bWxaOPUpVMQq5AioGl0t3dWe1CUkJsDeNx5+lx3Zm9Y1mFmayyXhvM
	 wKZVwe7sFdZw9Ivpd4zHQi7M8RDPj8AChJr7xu/GjwANKJZxw0VRZB3+FL3dEewBYCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmJ8QadX;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16126606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16126606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KmJ8QadX
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57ed36fe5eeso412394b6e.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378080; x=1796982880; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
        b=KmJ8QadXpwz+TO9vfNXf1XNonFR8KnxibbxKnLl/L8qGDxbOC/bhfCDqhzk/X9J2I/
         fTwXt9XYO1rgEjJ4kRxZIlbMUhiNiQ/PcXTW8MMoamF60uOdW9uU3J4n65KRCit7+6HO
         c5IofFSkjXmKBvWSCmMurXOR2hRFKmara3q/0GRECYYXHvJFa0ArZ/pyQ5OimGnv0TW4
         hGTTWYLLm6Lqw/PkO5FkGqOs3JrK7K++It7pUQhgFx0InKR9d6j/1BMCWXkuB1Myh/Cd
         iJhnVwvfBp/a6182Ft6fcpAu7mgza4nP2UULEIyvap65UHqaMcLdTmdvKfm7bdrPS0LN
         F08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378080; x=1796982880;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BCRRs1+rogQ/7DCOQmoG2A2JJYhIfKd9s39UDoIcVn0=;
        b=VcYCXsBHfHQaCX4BmxWVVMptmHlukUzFUHKg9i8auK5M+pzt5343Hh1WBmOjbbKy4A
         z8qgPRzCqsIedf3nCSwpfC5mt5USr+wlL114FmMYcLc1aVpXjUHSKjWZGWh+rRj7XDg+
         lxRgS8NOmHtSJXgNBlwigrEhCRrJf8cRqDvOfcwPtcPow3XCZdo1uSizSY1kbW8oUMNX
         +Z8fS4JGxEq3sUrluR7Wbe7NmiFiH05L8CHaEH6NKsmj6DuukRwwerhiIMZ6kITA42aI
         i44db7jadCc1C6G5G2v5uSdkdXe3jMosrIA0cFf7MbrQ9iiD+tD1eHJjOZi+09qNhGCp
         oLXg==
X-Forwarded-Encrypted: i=1; AL+hErFdlpSRNuE/oQiPvuChCTvxo5zIpJF0F0nIEEXdz56Sj/4O7Uqxp1BFVIha4ziY8i8NLa5r+Cm/a80f7KY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Tv/nrcqpTJM1U3arj9MJtVKWxhJIaYENDtzZkH1R8MkKoH4TF
	30Q8lx+ORb7ReT/Fr9AkChSTpXDWmQB2a6TKqxNP2Tx6iryNANVL8a4B8FRtlTvji5M=
X-Gm-Gg: AZFdTZfBGzoL7ti6KpgC/iRbalrAYFbqGB3sGhkrf2WFJlMqRcMPuxolDvdlOycyh6S
	oS4G0/nV//5oIHSdyxiVFwhi8+Zz0OTST43KEQ3BqoUhFA48IllhEnG0VCWwhAcnfdzK5X1HGB+
	4OEC+tbTaL3pMfd7XYEhjhYSUkQrO3krZCYKJkgEE3GTTspX6h025OiB2KxO11UFg9AfalKBDSc
	OCBTOrit41z672dNJHJu8T6uzVtSxR2bygujo6jwfSudPjV+yni3IZ+EJquigufX3NSUQvocanx
	G8c1BItVfIl58ttvFCWL5+z1zIimh4T+SGHK+lBWtzmpidsFqlcjVVfSFmJCSb0Mhn36eYAK6R5
	Gl0Wzr/XmEc2YM9IKl+jEOt8wW3v/lAwukP0Tab1mWIc/t/RXHbQHWbBk7oE8wBf6OmazYtUayQ
	MP/GDVKVzVHnVeu5jhbjHKwe4W6K/meU1sJGFNTRkGkcwTQbH0vt0HDh0/ZTEEc2CduH5yUSEfu
	Hn1M3jsKuH9TCq3OFa/krzl3qAydlzUIiqx7yfsBqF3D2VK1YuEeuX7rBavhGkXzSgkUodCzOWf
	doh5hc77Zg9GokmuoCbKY9k0ESJVsVQLi+292XpotT1Lp5/h7o7qw5M+m5KfmJDj90COS3UU68O
	4wqhIdGyuJ+lRZ+NG9SMwnr0FYDpxNv+U/34dmCfwjuwUyoRTJjPyFcOoVdN0QIipJKZY3IZGtc
	fmoPrGyT+mNFKqL6dFyiFGqseDtRn2mpl/6cDXikXZbJotYiBXlZ5IbXI=
X-Received: by 2002:a05:6808:4488:b0:4f8:4a95:9b3b with SMTP id 5614622812f47-57f209338bfmr1243519b6e.68.1796378079953;
        Fri, 04 Dec 2026 01:54:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f16740bsm1292955b6e.0.2026.12.04.01.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:54:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:54:32 -0700
Subject: [PATCH v2] serial: 8250: account for partial receive DMA delivery
 to TTY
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
Message-Id: <20261204-submit-serial-8250-dma-rx-accounting-v1-v2-1-f84eb4abbb2d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwW6EIBCGX8Vw7ogQt62e9j2aPQBOka6ihdG42
 fjuBW16bwKHf5j5/n94sojBYWRt8WQBVxfd5JOQLwUzvfIWwXVJM1nJV1FJAXHRoyPIY2qAd3m
 poBsVhA2UMdPiyXkLq4BaSGka0WGnkSXaHPDTbYfTx+3UCfWFhjI+d2gVEXRQ3vS5RPTg6YLHj
 X4BAb+XlJBOyjlAAbEteqI5tpxbR+Udg8ehnILl86J5NCMfnF82fj7kHm4D2nuf+WWSxZ9PTta
 7SFN4HF+yisPp39unI8AI8dZcGlErXV/tqNxQmmlkt33ffwD6fmPWeAEAAA==
X-Change-ID: 20261021-submit-serial-8250-dma-rx-accounting-v1-4122c91dedbe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

tty_insert_flip_string() can accept fewer bytes than requested when the
flip buffer cannot grow. The DMA receive path advances past the entire
range regardless, but does not record that some bytes were dropped.

Increment buf_overrun on a short insertion, as the PIO receive path
does for a failed character insertion. Keep rx accounting for bytes
received from hardware and do not retry data after the DMA buffer has
been released.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-rx-accounting-v1-v1-1-c11795914ab4@gmail.com
---
 drivers/tty/serial/8250/8250_dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..46fe4ebbf451 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -57,7 +57,8 @@ static void __dma_rx_complete(struct uart_8250_port *p)
 
 	count = dma->rx_size - state.residue;
 
-	tty_insert_flip_string(tty_port, dma->rx_buf, count);
+	if (tty_insert_flip_string(tty_port, dma->rx_buf, count) != count)
+		p->port.icount.buf_overrun++;
 	p->port.icount.rx += count;
 	dma->rx_running = 0;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-rx-accounting-v1-4122c91dedbe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

