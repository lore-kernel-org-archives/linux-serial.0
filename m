Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219051;
	b=Jd+3ffyajwWKctbFtrF9t6THnoMq7bV/2xuO41k+oQzRQjXFA7ieVO7TUYnKl6JNcyKD
	 +pGTcrFVLDxTdzte6eCUicX/IXzOnJWovfazXSXAZzHXIkRjNcXr2i2tTygjhd6oQFe8r
	 caskEPH+Jx/41WMy2tMhYOv9Fj8KBOwIEurn96/8ejaoZ00yW6Qr+/5tpsUSNLous5vmv
	 6X15fQoJa/Nn/WZMcMeF4VIrGhAL33ffgXwZTAx+sle3pILsYMEbhzL3j2z2TrTTsRS1t
	 he4C7KVCNFf+OSD9w40ukeuHxwmGziottZ4yLFc53QaaYO78qIFoHgibpoDBWuYYMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
	b=4/ada64pfVfDKPyVDJ1JZMwS3u3HKKHh/jgatRrgI6AHPC3YK2+tpb5YbAC4QlKDCiU1
	 yMwVudM2sErLDpjL7l4DMZwc9sZ4BtdykHGnwE5R13J1a0CGzRoPFs2allYBMgfV5RPEx
	 L3l1bCBVISMGPMl9uDE4mT9edcIp9cP2e2GeUPKswIf3OS1bDrUO3YtN9uwmFaM007FXC
	 HldTIBXAQUVDzsG2d6GEiN651V9+xo/sk/f8q1G6xphv5+QHc24Xvdf1ceKbyFJmofgFU
	 /XOlsx9+QZZX1XnjZAL9C9LHWK75tghkES4iWbgA2P3cq75EJVTCDoWziXCLsOfQljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B275606A329
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 03:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B275606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4877837890fso1431588fac.2
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 19:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219050; x=1797823850; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=vFTedW6a5G+ddELgp/LTnj5XFskK8GbhDzcsCAagv44kTlekmwA8IN3awFSEAmh7Sq
         OnXZq+cuvZ70EVj289ODkF3ssPTD1aa4649jjrrQKKmtKH/3QhX2BK1oaTtAYAm/+V7v
         6PyS6kHVK1Bcj/W61EFLo1yb2kZ5R1/MgqwlJgPCaBhyuR9A2UwkQwZ4nIh2Nlf7YQ8p
         t5eKYnu+YUHiEavZ+kRPBdAVdYSPFPhjZzZ06HIvm2s+/0ACCSXVxdaC/OgVoxwVvoiw
         v7OeN1Xe2wWkteQPe0kw/VztkvtQbPm4Fui6X7zV08PibDTaOKOZbs6Gc/knqRqO2Svp
         4BdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219050; x=1797823850;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=ACjFAHU/SxSKWBhIGHp8eQmMcCaLLJ8Yc3UfrZh8ijrXjtWfHl3RQxpCqaZ4rR5Wcn
         t8QAmZorEkS8A/l3ONekT4Puqc7MuCKwaDqg7rHhbGNBN31PSthzDYu+vSPYwKI4lzEr
         P58hKl0j+NBcXavy5Ib8CjREWW8avM5q0YyWaxIOd6OKJpq5CCopVxfWkOWx29apfu3S
         sstwL6O28S/LTdpxovMMKQI9E034Sqr1yacLdmSlM9AkCJ0UxOpWI0ex0DuxSiQZg5tF
         tehU84otge+x9INOh1swWv+kpOGCn+asiATdzGRpjb/rd68HB2ywqD+JzU+65JYZIS8A
         ydKQ==
X-Forwarded-Encrypted: i=1; AL+hErHodNKWLrpr/IAN6wNw6XYMzCv81a+skAuZc5J24VhSkpAdbTB4A9JiphJ6fK3hEc1sD05rBuiNrlfEIqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr3xg8n/qHyJ5yKJ3S1w4A+Cui0Li/xa803UiXHYJYCcV8xTZA
	72KQAw6wN0ielI1lemsktE/f68HRVKI4irrS8KivQqoVPGd4KSCcGN/B
X-Gm-Gg: AZFdTZdEIjxSzw4/1JHBO3MYuUf9AODRUjAm6zVL7WkQui8fumXNUcTxuD58FQhrFaw
	3T/noFruUtaxSr74hfCVODskRoolNL7xCGiRbQAwSnO10mkTmIKa6Xezs2Ri1UaRF9rzEU/ssK0
	mzqbYjLzbkAk2PJqaq+vefZk9zRhDTIOaAxIicpQKCL9fKDEdAbIJeLBKE1dzcJZlz6xycrigZC
	nvW3+nswzpo8A0LYK1azuD1H6Ul5GHU4IgProHLW/22wtrxKkxdYwnebvoylEd2uwbitdJvq9BD
	/rJl9Nwi9OvWzxGvskthJ+wH9G4wj3QjPy9h/8gT6Y2FXT+kMOWMwNPS8EpPo+4/9imN0uyeH52
	lPXxgjHuahwS2wmLPk7XKvzlZsxI//7kM7PgLJleQgwR804LDJteHCy2ijunUnMOHXTiIV27gFH
	bJgP7l/PN6ZeNpLpvIKo3fVm+1WDjHlBeBWveBPeZHnYCkJ3TGM2LVdcbx67X+cAb21lwG+P6xZ
	h5GJdPFeic0wQAt5j//8m4edeoCQJK9dY7srudrNKkBB1FGK0QN2k/oOzBA8vA3opKiZF5FosXi
	CmgP+wPSJJbsFdWsmEm8ePUSzWiWjs+EPSAh+Z9bqEWc2n4eS4Cp8iASWYNMOaHZ/WHpyEw/p9i
	SSPBOALAawReCNFeQfy+0h874nGtflVddZth+tgj3cblgcL04ZV/Qrd6FjIah4Bnl12wBKbx739
	lLvMgRFhIaFZmJNg4yLTs0qnntBdAJj1bqAfsDhf+ftcx7cmjBttjUiRd2jWa9sOAHuK8RKHx+f
	nTr
X-Received: by 2002:a05:6870:d207:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fe2af10529mr5826431fac.21.1797219050058;
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Sun, 13 Dec 2026 20:30:43 -0700
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRS26DMBAG4Ksg1jV+AA7OqveosjBmMG7BpLZBR
 FHuXjtIbZRVKmAxzPjzSP819+AM+PyYXXMHq/FmtrGo37JcDdJqQKaLdc4I45QwhvzSTiagdEy
 OqGE1Qd0kUdjQCFaHAa0UtT1nB3ZoKBMyj9LZQW+2+y0fp72OzCeokOg00UoPqHXSqiH9CuGC4
 4csbCG1B+PD7C73LVeamP8tFN/4NAqUaoQkQrzrSZqxUPOUp4VW9miWr5ksmqqkhENfdazrn83
 yz2Skes0so3mQPDaFYG3Hn83qwaTkNbNCBIGoa8lFSTlXj+ZtT8PB9xKjD3tEexrBARyzIYSzP
 2KsTSi+wFkYi9lpfF5a7NWER2OXDe+NNIO1A/01pPCKWGa/IZ5utx94OE8pbAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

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
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

