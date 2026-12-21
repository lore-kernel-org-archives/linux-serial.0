Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876789;
	b=k7f0TjlKOhzNDsY6dA4/CiKge6Hv/2AQqcaY44wih2lca3F8w6NC+oblsJG/JAP5+bmM
	 zaAc3QT64GX6ZkYBpV2qUZKXh4K9kkzjvCj5jHQfLjMOWpBfYZ2UlsgRNm+hxOdQnk4Ft
	 6RHWloJQ5aZkzLEYPpAtbJWp/9ZLjNugtsx9JzudTILAdRFqu7hQBB5GtPCabe5TMD7ys
	 4BouWG/NzQ21sSR5FMh/0i/HAsOaWo2XLTwZiGcqpYoZTZoJulHwgh5gKd4VpXpv4Rxzs
	 09GNyvj/8Yh00hb/qghLvkeTT0agzFpW3aEgYtw29FZuE9qpQhftW2PMNQasTeRftQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876789;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Xu5bgbFJwxKjQ2bZlB4cDSnfoek6kMq4P+B66gc6KxA=;
	b=E28+Dr2MpXaabJ0nF3hb1pxyfpOX29o/25AVdPH1kXkCM2QFgZwXRryC2qwsC8QheuoZ
	 qJtGEvmNMgjL7/od8qKNcuZEnSO2kiqv3YlTaAHCb7SNHj6LgJjZnWSp7FmTt/sEIXQIf
	 ujEdu51RvCqXAZ0HFU6GU5ND44miRtT7Zs+159FG2xs+YV4o87cwJz1JNS4asxM1GXNbM
	 fdBL9llRR6nXYDXDN1R7BeHLfs+M7XDgUgYbxXVRU4DtmESWT6MFH6uUUdm7PxIQYNVwd
	 dfUQitM0hnKz+3Q6qJkX9Pcfl/coKAKeTP/21/lpsbgfHMN1ikToAQuo/04GdjaKrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Uk8Xnd+2;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C188606EB0B;
	Mon, 21 Dec 2026 18:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C188606EB0B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Uk8Xnd+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=Xu5bgbFJwxKjQ2bZlB4cDSnfoek6kMq4P+B66gc6KxA=;
	b=Uk8Xnd+271yV6vWA59Bcs4rUgfLng9mdZvYHRDX9SFG8iIAXyHtR/h5i+GuGh0
	lbCtw8DeEaLhODT962zv/pqVZitcOdtd8ANyF7mg+YAeP0u2E+nADQMdZz+WACO8
	Vm+AqUW0gMIC8VkOYBDOgFBEcjnfPR1oF0RorJiag7Mho=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgD36CAvbClr2RW_AA--.64852S2;
	Tue, 22 Dec 2026 02:13:03 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wBXQuorbClrV4MyAQ--.49238S2;
	Tue, 22 Dec 2026 02:13:01 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject:
 [PATCH] serial: stm32: use async DMA termination in rx_dma_start_or_resume()
Date: Tue, 22 Dec 2026 02:13:00 +0800
Message-ID: <179787678030.243262.12253524350443819310@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgD36CAvbClr2RW_AA--.64852S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7ury3Wry8XrW8Ww4kWr1rZwb_yoW8ury5pa
	1xtwnIya10vayrCw1DCF4jvFWv93yrJr9rW3yDXasa9F1YqF10ka45t3Z0vr4UAwn7t3s2
	vr4qyrWrCrnFkFJanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UoE_NUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUDxwAAsw

stm32_usart_unthrottle() acquires port->lock via uart_port_lock_irqsave()
and calls stm32_usart_rx_dma_start_or_resume(). On dmaengine_submit()
error, stm32_usart_rx_dma_start_or_resume() calls
dmaengine_terminate_sync(), which may sleep and waits for any running
DMA completion callback to finish.

If stm32_usart_rx_dma_complete() is executing concurrently, it attempts
to acquire port->lock via uart_port_lock_irqsave(), causing both a
deadlock on port->lock and sleeping in atomic context.

Use stm32_usart_rx_dma_terminate(), which calls
dmaengine_terminate_async() and clears rx_dma_busy, matching the error
handling already used earlier in stm32_usart_rx_dma_start_or_resume()
and in stm32_usart_transmit_chars_dma().

Fixes: a01ae50d7eae ("serial: stm32: replace access to DMAR bit by dmaengine_pause/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/tty/serial/stm32-usart.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/tty/serial/stm32-usart.c b/drivers/tty/serial/stm32-usart.c
index ad06b760cfca..70f45eac2bd5 100644
--- a/drivers/tty/serial/stm32-usart.c
+++ b/drivers/tty/serial/stm32-usart.c
@@ -591,8 +591,7 @@ static int stm32_usart_rx_dma_start_or_resume(struct uart_port *port)
 	/* Push current DMA transaction in the pending queue */
 	ret = dma_submit_error(dmaengine_submit(desc));
 	if (ret) {
-		dmaengine_terminate_sync(stm32_port->rx_ch);
-		stm32_port->rx_dma_busy = false;
+		stm32_usart_rx_dma_terminate(stm32_port);
 		return ret;
 	}
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

