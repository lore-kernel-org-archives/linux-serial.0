Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764778;
	b=rnHMs0DToc13qL+h555sOy0QO6LUi0AX5MpqYzQOHmMB1XwrTz+vXi64fUE42+qRo/eM
	 ZUH2sMclMDeUU1LO4Zd6d48ygmiuVt49xx6pI/Z4Ui6rkQJo7o/T5Ac+oQ5+INhC8g2KR
	 PtowJ6/1ortLy/QOWgJFXnuMsq3VJDrMvOoHaaPso46jUSdNdex05zdtZjMYLoGeYohs5
	 CltDrSPqvOT6jJR799iBThgrxSbQl1eLukWml8CYDbXJp086TR3DFkjXIjWltaI/OPEGB
	 zh+z05FUCa7WPxBpizZEIBxn+2AnfzIuIgVq+oDJUHUny06Uim/HD/ZwSoVpzJwAaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
	b=A7oSdNkYUZITrmfjW4zPsMHwO5SbO1iHGyDIBCUpSSQMeqx+MqQhI5GLxKIQZDd1p19r
	 MopenQb42QLsX60oddnQAprOe6OpHv1da1p2WUh3wv7jJpO9vCyBEG1u368ovnm3wRzQ9
	 0ZwFk7VQRRtjyNK+g6sc9IcrBMFPvUHsFg44w3yBKbd486ytJzkq+SMLWUI/fWi19OrJo
	 SNRLnR+6LKfLBn7cCCeLKUwf3iE8s31ZbNdmsFVSeOPUzvfEcCUQEQDMtpbREkv54mCNn
	 ID3pN5HZhUaQ64VFNFOIyaneJtAdQzG+l23xnOb2dGLnQiexpABzFNKt/cNmWbVQ+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nKppLPZO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CAB606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 21:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nKppLPZO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso314077f8f.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 13:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796764776; x=1797369576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
        b=nKppLPZO1cVlq5lyZs4qj0UHHJBk/BaoVFBfNCpDRwDB7PAERuYfghkCOgKq8sd/L+
         WB4hU0+OJWKrx/crB2mG+lWu9pB/7jMlZEZWEJy0KgQtTGegTjx+GWyqipnVJwF1L1u6
         fCVAlnekLscGHjXnOeXlsMAJ/JhYGvFpR763s5AmObtPrdazNS+p1gTfb7RpYSEl9rH0
         IOVPXJq+6iDLT5FOdxa0jzS3VgWI3zm/S1X4yl8Zr7DCObDGcXnk+pUbEediT33pCD6q
         IkYJ4YhgrLLZ20ROZglNxJepvO9kBySzKdFtGM3r2sz74uU6X31C3EfgNrib76FOwOnU
         z0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764776; x=1797369576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
        b=WzApt+pWXqFjEFEW0HnBW2OnTgnCns4g5yTEIh3lSUzMQbiTYCrUBGTsPHTGvH8Uin
         As2N9zLwFXphml05iT+IjT5IKhBJvM+Z1PhalgWgnUvFCaeUecqJxtSPo5BTvgVQvJfh
         xPHRUGOVguNFZRx4F+I0WsPQh9qFCf0kiz/I7C4HiMbKl23DY6fm69i5Ptw+484i1DVV
         bWCVe7+y9+kAgzFsrbLlItFWVzjgtxckhl7X2JvQ7dCDQLczDE9swlAtAN95GmwXQAuT
         hx/Xp40xYhfK5rW2LiynZl14YFhWRgUhePp6WaXKHgA/kLV0itOPpRGXlj7iR8jhBWN4
         u/7w==
X-Forwarded-Encrypted: i=1; AL+hErEYynmagrpfcD9lxesOJlEiLeES9/gqPHDNOb/w42cMtlAZEZm778qdOy25sn32SKfugzOZUPMb3SjmK24=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4sl772+MnRbLU7nG+3bLZZ2hASPIgENsvuvSVWDI4eUmYaDRH
	NBQ5xKDQsUFnGjmjKEqWcNTkFqtuLScmQ6jeJaQ9Mh3UHP/mzXG4klZ0fY9tK7FjVKw=
X-Gm-Gg: AZFdTZfOT0B/sXsapeuuLDsxuUbkRFsdp2VsnvKr3kdt6IWSNSneL02gjpn34OhFzIH
	pa7q2J0hjbQRIsCCmLO3hDz6miI0JKreRheI7t1u8wORecWVvBoR4NfDqERR3thlgwKLJyfwHwi
	0q/ZOICkblS9YzIAJ8+8bQL7+A+5oTlwGbWxEiPDOHQyWxm/wBobru76+k6PbGeg1hNdvwsb360
	wKpKlN/szZyM9fZLJKziEJGU8ve8IaV8OobGbk3tTnZkXhjk9NLgJrkh+FHpuWK8Vx5eNuLy8m0
	hf1xOTL1ZkXpPIsF2bySJCOnc0Yf53i8RsRLHQU8gxaoxFZTw4m7SWeuc5El4khmtnQykY99Z0k
	I0wCKFdNSQF00a2tcHP8+tjLEoqkeJDhIH54dZ6n2S74VtRzhKuxK9RIwu2/Giy4xsf4PRcToKR
	ybl8jpyQSC+Ua0KxbrDoUpFRGsHk6gE9X2WR7Bz1NE8bxdMbFHE+RJ3hDsqvRJs1Vu4R/YdCHWJ
	OmRtOWGb7bBU4LLcLotStu9H4FTYzst8rD2Oa15ZGPC0LE0nWo7oQePgOsfaozff6UjIqL0AMGo
	vyT/IFjuKOOBX7s6QyAZUy3f3BIDiW7KY/hGn9MLSSYrJSivURPg4Ho=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr965143f8f.33.1796764775723;
        Tue, 08 Dec 2026 13:19:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e0291f1608sm1421263f8f.40.2026.12.08.13.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:35 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 0/2] serial: sc16is7xx: Two simplifications
Date: Tue,  8 Dec 2026 22:19:20 +0100
Message-ID: <cover.1796764294.git.ukleinek@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=788; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=gjDrLNiWA1W1ojinr8FdnrlK6A4POowM81YFVJ5orOU=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHRYICXHrivT1PHeqFm8gd05DW3ebDEdeFN0w R1/sJEtfPCJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxh0WAAKCRCPgPtYfRL+ TlvdCACkFAeyLpGW6kAt784hSIgX2oI8FOgLVdWd/5Hd/BxAwmysK7QL/2irMpfMuvTRPKeA7ns SvmBrR0BuijHEIG8Bg5UCHZ8+68GYGGrMFdHOmPxkdnV761ZnhVG8bgfySFysjfmij8vUeygRhc lj0lgBUz9EaRXqJz6RP+EPMCsbNpFckA7v4Gz9/GWEQtF2GPW8ObiRKNpQHfouy2MwRj21MCas0 1t1naw4gy0zNLa7dAIcbYaypnpGtCYQlSvkjFBUN0Spe4Min5ydyJuyGeLykaAP1pF3JcuOCnkM DV71GOqM215MR1x6Ooh7L2SAkinZn69OCbjX/iAO4su82sM/
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

Changes since v1
(https://lore.kernel.org/linux-serial/cover.1795601260.git.u.kleine-koenig@baylibre.com):

 - Fix a duplicate word in commit log (Hugo)
 - Added R-b for Hugo

Hugo also pointed out that a few other drivers could benefit from
dropping __maybe_unused, I created a separate patch for that, see
https://lore.kernel.org/linux-serial/20261208210550.4155398-2-u.kleine-koenig@baylibre.com/

Best regards
Uwe

Uwe Kleine-König (2):
  serial: sc16is7xx: Drop usage of <linux/mod_devicetable.h>
  serial: sc16is7xx: Drop unneeded __maybe_unused

 drivers/tty/serial/sc16is7xx.c | 2 +-
 drivers/tty/serial/sc16is7xx.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.0.rc1

