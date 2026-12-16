Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388016;
	b=j111HhwzYTqxdx5Q9aNfcIU3uP9WFn8za16Qh21rc5fzQQ+B2bQ8MELdmDx5bS/RcSCs
	 RYuspuFJfXliNdAJo7vTktzsjXK/VOY2MsWw3+qcceXeOcAGnhJgAfw/ghviVqFEYGMHv
	 uZmNE8r3c3WS7joySeVLo6GydhFNgc9zBmawGgw8CfX+7GbD00ep3gk+y14llQsXvGWGS
	 lpIcv34Zb9A1Z7jpVCcTmDvuvrWBnT1qpLB0LiPvSn0DjV3b1bqga5L8/T8AhYUKlg6pM
	 igfaGk8SnkP5FMrgYIh0w7HFCDg+3ZAiqzuQsx9ZxjgHEMJeKWyXIqjlC9jEvB9p0NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
	b=SD1IEJWC5eEdg7dXK7ucRDpf4YDqJoeL6qySBp4/6OIQ05fbU9a+E16X54nE36pXkMBh
	 07qMI556NUFiQBq/2yxiQ4WtnLP/tBfCuf7eF7jRlBhXyKOtFIyVpmazlUHHHsC5jyOKR
	 KlOIq1xUQ5vvHg3po9nhN8vJzsU9fqCCUabk+L24YRufvW6+oq490MK0QQs6sB7zsqjQT
	 Hay6fP+3UCICo6IrlE0A27wqyDS73CQqyH6UmRZxSl2AUoHgk6fVWt4gKhycF5Ka2BLKb
	 JneyCNZVrCP0/d7JXnmMprmuMlbDlDqLUmm4U+p62jJyYlDvseJ/Zj2XHEOMN8cpc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePvTa26I;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C55B606A6A3
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C55B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePvTa26I
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8649b7326adso1023123a34.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388015; x=1797992815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
        b=ePvTa26ITRIPCHcITjhmObBePpvKpJBx0sXGxzCKEPc0AAm5jv/9DfrvW6Mx6Hj0sT
         Q9knzf9orw6vO+QEqXx1AWUaXKw0jmarPrTni9U7K0ZdhNiiqzySIkkYoVvkrLsaiPSF
         9HIyWU2HmySSEmF0wGQvBS8LN/WcB7+ot4/XF06AHVoyXB3yePnHBHT8rdyrlqivzUR8
         wP4AyZX+Ww9RlMxLYtzkuYtu+GS8cbi/XE6qrvhCiexJ+LYcLDIQIHqD8M9NjXWagKvh
         /VTtJ3e4WEJH7XOLgm4RNpK+rEDgXD+FnvJWUNhAdiWWDbH3779R6XkCH7FbLwpq0+v8
         th3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388015; x=1797992815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JGvXo3espCEzMOTroNQt3KBTPAIEtZUezW+mU6jHjY=;
        b=iuirGVmBQvJ7rE/0rhtfSDJaOGnlyIrSAe3VYipODxU5rXXNe7EBmAlB+x08qU92cf
         xIaS3qB4Y3ZjJyO4TbjDh96tgd3qb/2mCT3FjAm6XDzw4U8/orSxXwQI+p1OydXGtw3f
         WqBgMcaTKgVSZphjRAj8ur1u83oHVnItI/IgrQKdk0XXzJCJ0UjTGP9+Gk7ZZRuCf8OJ
         N7SVneinKdKCZ4yqGJRd72LuqPEkxeXMG7ljCD9ZKdS4nOk/e/3WjN0hls3iSs4daX3m
         GH+aqQasRyV+GzVZpvfKQmRqZXfOlqw71Gm+fUzFMZj9Y5Dc6zmmHaIlpQa1m3AGul05
         6J8A==
X-Gm-Message-State: AB4q+uGXG9UE1ONdcpsb4Jn3GjQFa9LaeaxnrtCUgtYfz/cOxRgKhjl/
	m7sfP2gnPP1bwKS1JwzEs/IdDNmUoPbq1PZlnafavLCFUR1GQ9wavjqQ
X-Gm-Gg: AZFdTZePASb6d/I4jM4smAHPXMIauqaA1NKq3Lv9KZvohaD1GT+DbrX6cyw0j0unwf0
	yUQ6OKaiX4EMsiJMorVu6PKOZX4qFl2wccn1KaHMjbKEGqm7qSHqaS1xqjeANS8BfsnIE+TUau9
	48okFN/XMSwvhlvTwQ7YmuJIW62c8tcHGgGVMBDfgJKap9bajbPzvbKp6gOnO2/opcuWvlYbXgu
	iH1t+SfjX7uOU2iZRLprRTVgJJqjs4yhkysP4tsZRwJXvSC2rBFO2CT8RTK5ru9Rr0fr20mwZPP
	+ET88UDQydDF4jLn/eXa+7H8+P9JLUCcKlw3uMbg/vbj+5wNrm9Fr0Ywg7PicL35QsbJXfe8Kf5
	ySmaqjBrw5bN+FYvUZegY/FIp7xOz7HksMfTlVT4DOjckL5Kbuvo01Fhk1hWmuillDdWwCCfTMH
	Ub8HtDeR4GKYxVfJuEa/kl4+ILGb3SZOmpWwVppkOzAPdMIUyyFdfk/8N/2Q8+Q5CUCkStMdmBw
	TuiObrzFB4WfSqGMLIW0NEUOna7LxX8TBFVHS6Qa0h9h8g5j/xKsb/lcPwEJYEc+s50OFGoVdOo
	hzqxXCSnAXcrP2stysqefC7sFQmQeuT71c69Gyn9XXGD5Ai6N2Z2k30sdkdXvNy3HMQusUlmgLQ
	fOIke2bicDdnEjviUlOFdEikg72WwSM/MWbC11BOdRHf8rAtVwMyKNws5PPN9bHlhJWK7kfOD5w
	/t9ozOHU5+FIS9kVfWnJrgzAIzjAAzEoFNseA6mFWK9DM47yrh8zgrgK2/sYPOLVSMZ7B1vRvfE
	yM=
X-Received: by 2002:a05:6830:314b:b0:862:9bc2:d39d with SMTP id 46e09a7af769-8661cf56e12mr556038a34.26.1797388015189;
        Tue, 15 Dec 2026 18:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:44 -0700
Subject: [PATCH v2 07/16] serial: 8250: account for partial receive DMA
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-7-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
index 783ba6d5a985..a0d4dfd19aaf 100644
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

