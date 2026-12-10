Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946576;
	b=fLiRCbCpCznW3zHYccjwyM7Qu1yzmRw8utR45dOtAiiTbJNAOfcQvKZEv+nCQZgtytUB
	 B2rx3lwlWcHyBpnxRYM8F15D7eIiTAn3q59dW3YVZQ10hU+mMBkC+ED2qr/7FPKdbNyIH
	 9AB6yggCZ4+zSt5Uz2vzwfwBv6JTssZRY9rpfM6OMosNwUghhyDI1lZrdVQqfu7O6oO51
	 aqN/cxxGrOgddBlp4/6ndLmtp5uDhszSukxo0R/boXlEFtIpviqGcBFXzGFvBUbW+/Shg
	 4buGif3Wxpt6v/oYyGHKBkAWLtTCdr5+AMYkrO20t6GuXlEmvJA0GFe5e4berhrAtVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
	b=Py9tY9Fpu5hDf1OnHV+BaqxM14Gg1FvFEzz4Rkh40/YPIKwvdXkZws1uz6X+JHnrwZQa
	 fcBhXeZKRaLaja0jTKrN5/rFlrla06krV5F8laYoi0OTErs8sYnzb8smUn0fmMjBlkbqC
	 U5JhhKQMfdqWK4lGDTqmi1HFyIs4Rxct4UDRHgRARssiR4107DvG7V4obphAakgX0P2wI
	 C1pzr/Dt62K6InqIpuqmpdifd22Sm52LsWrm2mbxc+Nss2UukcMd8eyYoaQaylQCpFMN7
	 5YYfQdm0IaLdzQeUozRVGz8BAx95tWUmGgyqmiN+FxgSHACFhvi2Asw2ESWtvbM/mZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9E8606A327
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8643d4fae53so201170a34.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946574; x=1797551374; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=MFWkB9kfj7dB9QydTUXVeH2G3rD3Ge2JX85Mu1XEdDLwOkYPjQVOi2yPBcetWj3TOT
         DIHXq8d/zoqDLh0u4kmDZ0dlrjEoeDqAIoMJnFtY3quWbHTILza1diJxA7Xb2Nf0apYh
         NfqmXMXdPfJ75SuM3jZcpdmBlNyIR+AGRVSyTcSlUOuxtugT3l5k3tTGWnK9uKZ9Z+F7
         OGHdxZcc8pHw5I+DZaiCN6WJftwN2npOU8jvxGcTHFMM3F6ZoXBKZFnxgKOpwjncYLz3
         yITDyOnyGTl+1B244AbHI5lj8czHe02QR/iB3O7FO6P4Dvs2XrrWCbERhH/n3J1APaYN
         EzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946574; x=1797551374;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=aAC0sozTI0yqq/LE1+BiFksxpFx4tBci5jRCFDnlOkEbWQgSKgo1TsJpSvydnTZMCO
         NGZPjREwZLgRhbJTYsW7ziaGZyo1wp9lBU/nmclmkRAoVyT8PsVqOwcD6+HSgemsmRJc
         biFjuOtKzFXPRqEghONcJi3sr4IIGBnrqQBIhEzjsZYmKKJdpE63igPZl1YS6ki3GuDu
         ujJ4H3TtGQGtkS2sKCc6Sduhkgn2FQ+obENRKxcFiRt0kQaN8SjQNaLa2EuIv76CFI6K
         mwlR46yj+u1ZdMXSgu45zsHm9Ac2qWQnqeSYNvpYwoi7V67FkAhRaKOwF5jXIeYRHV7H
         d+lg==
X-Forwarded-Encrypted: i=1; AL+hErEGmFM3HLW2ElmfE/ysIp2Z45SMORuAcooEliNhqup8Vt8zpCDxEgfpOI39diG7s6+mK5o8lZRj2T7gqyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M/dlhLbfhlvdp5QOmq+OmtGR1GSYSNafIC+LhmilTCfl2jO1N
	+mpeZJnnYKa15Ky/7SyPPh1bzInpcn5NjoB27ew2ft0+rcqdJGNpNKmv
X-Gm-Gg: AZFdTZfy4G/BMHWaMI/jot7+8gv1D7+B0BV8wnUNZFh1dF0RYMVEFRYGYgXwDCRdQtN
	cRaklTmcgecjq32uvsTMW3pXvgG/YCw4XzCujiDDIiZwrv8reHX2KHgQR2jcWPt6lamY1FXPY1r
	2c23vhyQtJZaCpCrXOJwy1991Ln2pZRLAJC+9AVgQ80InsQZskyH++VAswU7TaO8y86w0ujtMsi
	gN6JV/rwYg4bAHZ/4pcQN4/cDTIPs/2z596OuFll/fCWe6j0Cx505wdXelKVsm6B395zpfsH3ju
	CGw7mSuz3wiRiHS66Br0bwnTnAhX7kV7WNVIfEEeoHZLrpj8IeEfHgQxCtL2S+NrT2KuhLBIijS
	Zjnno6mUMD4WlVJVMktiCCxyGEPH2dW15SO4VeLk4Khr5BQ4z7P3dI0DEO5OGYwaKbrphBS7juO
	20ct+wIJ6PGD8eWAFRWjhiQ099SxG7PDh6vaBGneUtX5lgxAM0KF5A9JI/QN8boiU/FQV9EyuqS
	R1ov4uAETodhLgquVrkCmRSrM/m6SpEQrzz40t4Mc9G6mziKlHKmRid744iDN/8W4y3AMwpwn3B
	neIe8EsCYd64u9gRU9eF8V0NkpASJCPrG2Nso7chGEqj2dxiQmeNiOwl4XCkjWyHh/vEUg+mFs3
	IKA46MctdmMxh/kZya+EG+2g+Md6opaFnZJ0vq1Bxw1px/NdpEKZxb+14UOm1ZYk08xfRzc+llX
	KQkFgmQB9AVDYr4CuR9/VH1Yf/kZnWuMYnz60yGLLOhJDqF6w7LpVGobkm5jZgpl4MSU68FMbaW
	dY=
X-Received: by 2002:a05:6830:3e03:b0:85e:f43c:48ac with SMTP id 46e09a7af769-8645bf51cf7mr1350707a34.17.1796946574141;
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Thu, 10 Dec 2026 16:49:04 -0700
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRwXKDIBCGX8XhXETX1GhOfY9ODogr0igmsDpmM
 nn3QpxpMz2lAxx+dvfjn58b8+gMenZIbszhYryZbBC7t4SpXlqN3LRBM8igzDMA7udmNMTjmBx
 4Be8Zb0fJaeUDWk09X3LedCXsYV/lUEsWSGeHnVkfr3weNx0wX6goomNHIz3yxkmr+nhFdBXhc
 IsrxXJvPE3u+nC55BHzP0Nhh1UpVKqqZVbXH3qUZkjVNLJoaIFnZvEaEwJTFXlWYrdroe3+Mot
 fJmS715hFYO5lGYp1DU1bPjPvW3IOL3P4Jtri3JIjh3hIeqKzPwihDaUndBaHdHJanOdGeDWKw
 dh5FVsh9gjtUJ/6GHQaZPIT+PF+/wbUortSGAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

---
James Hilliard (2):
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block

 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

