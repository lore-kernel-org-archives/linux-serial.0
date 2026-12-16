Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388015;
	b=YCC4knCG6Hg1loPykfJR3iAHwhUd8bcPef/sWehSq8DL0YQcgi8xUuv1wrzVFx7lY4hl
	 9W4nIZPKPZ4l53JgHreHOSe7BGvZPExVWuuPc+BioV4rrKmYvrLPm94g1/lqwo1XogIA/
	 X1+6FBkyK8dyeHZpcFALExK0dqcqTFXveiD80S7HNtvKRGFPv29VZk+JCsFA+cAD7PC2W
	 kR0vtxrcD73PrDlLRD2/fDUDfaeGInJGb95HxIgD8Z/OrEZCldIRGfI0b28YrBZ+qfaNg
	 uhpbZWqTjHJpXbKis8dhtFioWkgKZ8Jdn/7pcyYnjlDJJvZZ9ER+rhqjGAYowdtdLFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
	b=NtZIVD22OUCvj1Gk1sZSj0oFPDPA03/9d+vpPH5PwtPcGhtTtwBis2g9PHYoQ+OJ8xxT
	 Cr6Wvk/svL+PPACWyJp5OLll/LDc/fuBfKhW1oBGOMAnTtLVYTEG4mjIuhsaT6+7n3deD
	 AoD8ODjVXXfXmXj1q7cPC8vQC6kHrE2eJqYvAPQ571FtRwYzJKPKln/GGkfcmfzBYCUXB
	 Q9OVg2Dy5U6xmujWHfus0e+DwBpKdnNpdNSDttyAWXV4CDqKMbK0KZikLYjw452geOcaU
	 0SdUZkGe4ZA+mqp0cV/eXFtiBPA1Nakl3+UrbdNA2R/yicUPofkCYZBBMWTZwrtghag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iDs/E1Ok";
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4362B606A69E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4362B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDs/E1Ok
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71c60b5442fso888101eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388014; x=1797992814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=iDs/E1Okumqzmkc/9XpJe2bDzjWU0s+dteuv6QbE3H5xuTdjHcYs6bMSRAp/Fo+lGS
         d+XZdXLZSZOtiABqutd25UQ5wDGVEr1nDljCxLvAOn9bOC+9pMhIHfGcqqoTSh7yFYih
         Y7/d66s/l5l0J0T5NI/WtnVYezZ1dJUP7xLUsjjrWXmjTRZma6QcHkjCRf68ENMOG335
         m44UN1ls0qiaHbKcMLD3XYmFZz2LFBc9WRAwIo7i7oXO+zPtMbjeY3hGf4LmZwOYNVz/
         YaZ5Cd0Bqb0gZl7E3+7tCaUgKy7Gm7+G7RR8tccxhaHnaiu9tGeFasTzxuLR2ji1o8I/
         yYGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388014; x=1797992814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvn53v+Ujc+4PTjb+3NTu5OOCZqJHv4nT+oZVuhN9ic=;
        b=1LUg0QRL2p3V3D6P7KHqdQa6hoPNgEQvKvxOS+rKp7Q+pjYBKKXkG4as04lORZVSwk
         j2Gcp01MVyly2T0avnyCy5j9PeSDe3QQAln88hSe8oiyWuxmXi9L+vSh4fTrSX7ACIND
         6Y2wvj8lzcrOVV2QqhHHe0QjJHqRn8IXcwec/7A4JKYeyTR7QxbWyNZ0qIqIEQMi1vPE
         D0fRXrmqe77m5d7WOwtH4MCpywrpNZJLFpUdVOUHevzIbqAs/ZcEW7gcc7ZfIYpUmb7M
         yWitnbi5CaFnXrQL5JmF8zxgMO0DCEVHIIi8CUAAqMIbg49sHjlTaSTrx47HufUCVzJs
         n1NQ==
X-Gm-Message-State: AB4q+uHG11Afg3QLTv2paPjrvc1tOSdu0VAy473nGCcXFjpVEZG/0qxW
	9zSQQ9sTUSzdg8M3bdYOkmpizSBqGetWNoLr47m/Rsdu00bZGh0Jbb2o
X-Gm-Gg: AZFdTZcD612OXQ1wGqlOC+rXjwPxRlG/DDJkXaiacadaff2Qaz3jUSP/1XerqIssIaa
	CEvh9MUGmOon6d3/7PpaVz0jDWm1Dp4Kb5sArfxG36aDvWuYJQMlRZsiNY4HUblJv01dk1Nj5US
	uBCmqUqqXX54ChD/kvo9+//AfEUJzjCGWD4SQlwXIvPCE8vtfFm49+Zpa/NuqJQ8W/4+dOIsvO/
	fHNKZAbFTRvF1mN9C6f96Xq+IlP3KxQZmHCMNNEXEC2AS+RAY3VMwDTx+AvwM930L92TgvMrxUq
	5JnSM7+j+jduz+EBzUzfDZPYJotW48g+r+9H/qv/7qxwu8KGk2Q7lA0lYjFVwmUllIbgGYYV/8U
	NbkM/fFq2x5Pgx3SSx9TIWZvEXnICi1/ZPsiB2fEHKoxmh7183i/MsJW7a1pxcRMhNoruu5LcsV
	r6GpWa2AHkJ1hctdlikKW1YUPZucihqY5jTgY5QAhcPvU649o2vrQMed2Tj/UILFcYORPHU9ZGX
	NBwhQkjvOIjIqhsvxnaCu0q7FyltDNWglCMJFK4dJfNz2IMBbOWxa7DJ0nA3tRzl1T/+B99oheZ
	I9pGEOWdZlEM+faKthBm5HjWcCCakDEB1ihXS4lAQtbtU5aTvohtEClMdQhfgdc2+f3eDzWQhsL
	pfxsowxNuGoI5jhrkshMQBn8yIywrX+0YfNUp96aVFJto9dOLvdfXSbtyd9+UFqsTHEVQTlQZi0
	WkZG9dQpQ5SvY3irAs54H1Pyac2Btv+owBhzGw43nmJRwipOWrEJH9xIe+/ngw4ywGKV2KgqP3b
	dQ=
X-Received: by 2002:a05:6820:629:b0:71d:ff53:21b with SMTP id 006d021491bc7-71f6aac1eacmr1280614eaf.59.1797388014198;
        Tue, 15 Dec 2026 18:26:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:43 -0700
Subject: [PATCH v2 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-6-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index b6820fad12bb..4be4eafcaade 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

-- 
2.53.0

