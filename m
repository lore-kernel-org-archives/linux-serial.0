Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197302;
	b=luJp0pnrzLBXrHzPeA2Vhip30wqD8/czRBuVvZBPMWcedad1j/lllnS9JXWnzvHQhBud
	 k2nk18f0b8GjM88LiPxMPb3JwjWftODOFRCwFKW3yo9pkYBR+HFlR/fUgPr0UaC3+vGFl
	 gChwBvDeBKsDgXRgisnucSUFVpDssKxDO7rZi7Z+MppbTGoqzuLbDL7u3Ve14NW+m3U7s
	 EMQUmPm/Ne85evxY+QVr/3ZdE5pFdhA3NmcXVhxhZ9OpjJBzgmHN6AT/YRPIgYbnN6STW
	 NrUt2VGQVnWcdIq7KxDxgIRAGSHPRvAykxG7viGsPIDwi80KcStOonDTuUDaynXi+FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197302;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5qbZCf+nUX4k/eU+bme8Fe3z+yB91yLYsH40Ix7SEsc=;
	b=T+VM0WYoFd/tLYGouQ9eU479dfHtNLHcicNLoVJEo6DkVuBjlHkYNfHAfVASaV7RQthD
	 42sCvuUZNxz9pnj97rQh8LR9hSLBdKz860mLZZeqQqjph4z1crw5K1+puIsT++6bnByP1
	 IJkvTxKjvgdNb0hOx1DbAe6N4Mlo5vyQl/HFJureYY8wIOpJxlD7l7eoV2o8hY25+41gI
	 RpM6h6zpfhc/FS6P2X04ab7KA93YhnN6B6UcsIJNRDNkHRonnW6EB9PsjQ7eMk6laIelG
	 9PODkFxUWfCAMhK4yp4HRI8EFsloiLQreCpqeaU9URsgnnrKBvyIGzXOHMYDaSVvu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40914606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 21:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40914606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53664b4860bso32157511cf.1
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:28:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197301; x=1797802101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5qbZCf+nUX4k/eU+bme8Fe3z+yB91yLYsH40Ix7SEsc=;
        b=e3Pq2+SfsNOyKf/xVC6zPv3m3wclVPquArXTUvff5x+suCDK3g0x8ocyBzeY+K5czG
         od5endXZGQRTtka/AHMpoHUWznOf19GRobipndv/AWF2mqtdoZLEgy6Q5YAhoMJHw/w2
         Rl0aQcvogDzurhFw4UK/5f9DCtz1Ee57Syli86Xbkb4SRaeBAVDAed3jxUnkHRPdIoFX
         rJROX2qoyFtTwF8dn7MtrIW8bAClxAIKee/pyYJx2BMwd8/QJn26wXXbWgkw+FoCkPQ/
         6x0qdzr1J7RvKTIra2xM20rxGGTExfspnGFg3tBtpynqQ+UvwWgnL+77ksyRRhub7DML
         fDTQ==
X-Forwarded-Encrypted: i=1; AL+hErHij/U4wwhcQb6TJgEh56HFhqUOAdUmtwO55X/dAuQUAUF8+0kz1IPQ+IFoDmn0zqetcRd/O/ui7osEFcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ni80mgFFtXHFUFFokGIyhXl/Y/SSFwM0ODzgzRJmqii60eL+g
	gdFs2gtOm4tqXfnJ/V2i/sxchP2XxjgwhqsfMzm6ceszHkbkVZ4w7fM7
X-Gm-Gg: AZFdTZfkdf/0NwYCGErS6R98Df/jffgQ1qvCndzIB/owIwZmi+dMvNNaqKV2hb1G2Jj
	HNMdu/pmyfeXD6qY3DL4Mo5pu87YWFCDPgqTooHG6PLX4ywcbJRfC2SQFRvkjiSwoXsM032hcKs
	5rY0+s5hOsek7GbUd3cpfNfIBT/iXoaEhVI13v3nWkMHdli/Y/6qlpBepBfjQ4JVGfvyBZFOHCj
	F9xI4rdA+f60v6S+XVuEWLyKz/+OJOtx0tAjseEA9yNw3gt+VVoKr8x0QcEHW9V0tv/L+v8gmLg
	ygzkjrobsJmwV4/5m5sfH2+xEpoEoPMfNZfB4nqbG6hr/t/fz4A4PXIXmQ6/kzvjWc7Jj9gYGFo
	Cu0ps7s8IP5YjC0Kk8avSG9IeilwhOCMjiCDC3nPppbzwdGCeY/DCEdGp0aDRTn2vNyd3K0wyxp
	9ZtaJLoctgvbV0c09vhtu6aGd34TfRlCRm3skdRcm0HRQ24feC2QjL0dCMWul8pd3JpCbOp90ly
	J/m4QoCs/zXGIaH5fwK0ckGGL60aG8qpe1KakbzkdhmKa1zqnj2KxS7Q+706T6uG4Ma3NYWMGrD
	QjD83pB5smIfoIRF8LL6oNXAF8dhWEBRArJKi+UXT2uv/vXJeMwc51mhMfklDzOSt4qif/oyOI3
	D9NhhElVazofOgLtuMhXtjgxoe9QNAlnP1EUSbVlH2AH5CrYqR8QELb+99WypRg9SJjHKH44y9a
	E=
X-Received: by 2002:ac8:5a14:0:b0:55d:33e9:59c with SMTP id d75a77b69052e-55eab58c6ccmr85996421cf.15.1797197301240;
        Sun, 13 Dec 2026 13:28:21 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd57e42sm24373541cf.14.2026.12.13.13.28.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:28:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Sun, 13 Dec 2026 16:28:18 -0500
Message-ID: <20261213212818.21672-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ax0FbCZrYomZaZlt@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local>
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

On Sat, Dec 12, 2026 at 10:27:24AM +0200, Andy Shevchenko wrote:
> Wow, which variant of quirks does this use? I mean if it from CE4100 family?

Yes, it's the same XScale UART as on the CE4100, but none of the CE4100
quirks apply here. The IIR workaround in 8250_ce4100.c is installed by
sdv_serial_fixup() from the CE4100 subarch setup, and X86_INTEL_CE
depends on X86_32. This runs a 64-bit kernel, and the UARTs are
described in DT as "intel,xscale-uart" on the legacy I/O ports, so they
go through 8250_of as plain PORT_XSCALE with no interrupt (the IRQ is
routed through ACPI, which DT can't name).

--
Joseph
