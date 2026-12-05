Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452549;
	b=W3HNRUYJtTmau1t5rBNEgvIj1C7wLpAECysCQpQ6rnP9fupDk0eXg+A1DvFYKEb6/Uly
	 5N/RA3JgpnRg3ajqw1IB8hXbR2FJPm0TF8VLfVB1quMSue/CgXDgqxfYAf+jarWlzb0+x
	 dVB5EUAOiE2YCJgnUkL+gw4MCBnGyRu+KFNX6aKYpbtu/B0JjTd0qN8a3YAL3Z3Z1fk3T
	 VZXFdhe2p0rkQbRG4Rqi5ohb1gIv8g+Uxu0adrZTNJtjlWGaSJuckP+v6wMjl2GwGRl9s
	 VnnwuHAdf03HYBFQRAzV6/MITdU8jMaAjg0Et2wP9S9rLcBjD8VxsZHH/SJqqB/4VJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
	b=f7B4HRCDAOCdc+md1VSUD0CaXt80Sqi3JSIbB4D+uubb0GnyvkY1x9Ub7qNolzN147lu
	 H+Rbfbjh+Ap8CckVMw0TdKve+Ya7Ta/7z63boHVj/KesiFIh94DrWvMpFOOzy1AHqAoiB
	 /rCV9C0AnRu5g8neQIdbM5I408QsBFlP1rhzD6JIG1ivucjNNz8QoqOZ+wezSLPvhLb5Z
	 bUfqPjWLt6lSVyHFKZioi24RsoFB0Rv8EJb51z/PzmFRUMqK268H7dme3W5Hc9oDjD2Cl
	 H1wDNuBAE4/Y4yms4Z4uckyQYMebuvLrdP8KbtfnMFb/N/oe/J0OOLuZrQsxYJT8BUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF52606A330
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF52606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDknOfx4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso2278088eec.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 22:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452549; x=1797057349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=IDknOfx4y9GiBFrMg/If0ODkCuMRyTifVD9oF/NDSOGoL9XqLkypFScwak4R0zm60d
         3cy4y01iShuYLR0MeBlLB+kXNPN+WeWai3l8thEKjDVyfPhTcKRqsizLjUraQl8SIgJB
         aq7+gX3lEtq2XqeuWP8HytIJmYCQxHffC3kAjmYRkQsW3IU4CVPj/HjRJYH7REJd09vk
         fN7e9GrAWqDk2gMe62c2yzoNfj9+CgL2AjEFnUyRk6QymzWzVJaGc03YL4hK0Hc/yH6Y
         dXtVgPSulJixiY8AWiZUEeFyXZ7oGkR5C+Bgl01DbpkL7ZEw1k5ULkuFs3oxOicqSd/R
         V79Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452549; x=1797057349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZUlYd7YyiD/wKS4w368ZIa5X+NqIyKMXH1K2QF1Hhg=;
        b=BXplbQl+iqJXcKb/YhpUPGuoB2J1R/8QhT9AtsohUXfgNyqYHqT29qbQrTfGtyUnmg
         E7p1qHzHwKUDQBpYB9VqCzZaCfUSvlVPs1O2OkiClSWtvs+d4X2VjG+TRN3Oy44G5xGL
         bT0mRFai+kiBaS05cdSqqUeGBUoJluEI+vNlTdv7xV/QRSTI/uZ0Hla7CjWQ/H7AvJqJ
         3cYIQJWyyOxy7nyZbTgGv0JCCzk0cV23MOBUuT0M7KU0CyobyPyct31n4uqTZu1OOYTr
         fpcy+suqgHUHlBXC4kX/nj9Y98n79/eJj3DP0bSL30Oa2aUblhluvAHDKDqrGeefyuqc
         0zMA==
X-Forwarded-Encrypted: i=1; AL+hErEmb+j1d5fNtE7go/EPofnB9yZRvsi2DLb4Ro0h842zA7Tn89ML3pG6CKd1SRNfSKJztTgAYKUHjvaLFlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFccl/ergwLOMI+HfF+Vrj5ZefA5/Fy+3c8cydJaTF/lnDKojao
	vjYyilJtHCcnCRVLBWZqsVGz3fGWYhL1y1dFte8gS4QK2ucT934iAH2d
X-Gm-Gg: AZFdTZcQ0Mpnk3VE+jAkkWi1T9ycNTjOMU6zQtAvShlM5W4IFuTb0mvXUgFC7BFSe5p
	tJ24+wniabRx1LNgpk6DJFGFgL/GCtZ7zV2JaaZFC/7mi8LtV1RSRm/NdmUWn5XjJDkbGTSTA2K
	Hiuzs4+lApjuOVYdBedgc9MbYJLpnjXiPAzF+zcN2ZajTNF8asxFITuvhKLQm+8TglVVKeI1aCS
	aHWXeGAVwjLcy5ZJSqwANrJ+cw3fiNZyuQdkE9dDpkXX83ZpEoMp9Aodt3fl3ORPMQgsqXIvzBf
	uXG0oNXkOU62ux7gTQ/4FNrRoHxkakea1miJJqVqSI5bvQfXzmGGcsJ24HacW5n2odhxy73k/o5
	onoEtWZGYYUJmkEIv/JKN57HkSrQYJef3kwgQYaYGFXBgAeqjVhrmrPJZink2kfZNGwuDQ8KiHv
	FJ15cELGStGuhv2p1+sp/EGchLWYUciMia3iox3eXJxKBZP2XJelQT6jACTWCc+w/8xhqVwCUTb
	jzBHBjUrJO1yiYJ/bG4k0VZEUVxJy7rw0DJVyACbGDbT8TthykcFk1iWGdZGGW+LBWxFDbHYtOG
	U9RFkYgqd3LTfnw3TpxMFEd1Jbc8gl1trpV64XwGuoJOOJf9qcgCgQVn4Fq7c5pEyWM=
X-Received: by 2002:a05:7301:d196:b0:386:b526:251e with SMTP id 5a478bee46e88-387520ee565mr3869950eec.10.1796452548647;
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:48 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 2/4] serial: men_z135_uart: do not release an unrequested memory region
Date: Fri,  4 Dec 2026 22:35:34 -0800
Message-Id: <20261205063536.2519566-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

men_z135_config_port() sets the port type and ignores the return value
of men_z135_request_port(). The port type is also set in probe. So the
port stays registered even when the memory request fails, for example
when mcb_request_mem() returns -EBUSY because the region is already
claimed.

serial core calls release_port for any port with a known type. After
a failed request uart->mem is still NULL, and men_z135_release_port()
passes it to mcb_release_mem(), which dereferences it. When ioremap()
fails instead, men_z135_request_port() releases the region itself but
leaves uart->mem set. A later release_port then releases the same
region a second time.

Set uart->mem only once the region is requested and mapped. In
men_z135_release_port(), release the region only if uart->mem is set,
and clear it afterwards.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 37f0679964fa ("tty: serial: men_z135_uart.c: use mcb memory region size instead of hardcoded one")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/tty/serial/men_z135_uart.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/men_z135_uart.c b/drivers/tty/serial/men_z135_uart.c
index 861b783cec3d..2eddac1da37e 100644
--- a/drivers/tty/serial/men_z135_uart.c
+++ b/drivers/tty/serial/men_z135_uart.c
@@ -726,7 +726,10 @@ static void men_z135_release_port(struct uart_port *port)
 	iounmap(port->membase);
 	port->membase = NULL;
 
-	mcb_release_mem(uart->mem);
+	if (uart->mem) {
+		mcb_release_mem(uart->mem);
+		uart->mem = NULL;
+	}
 }
 
 static int men_z135_request_port(struct uart_port *port)
@@ -740,13 +743,13 @@ static int men_z135_request_port(struct uart_port *port)
 		return PTR_ERR(mem);
 
 	port->mapbase = mem->start;
-	uart->mem = mem;
 
 	port->membase = ioremap(mem->start, resource_size(mem));
 	if (port->membase == NULL) {
 		mcb_release_mem(mem);
 		return -ENOMEM;
 	}
+	uart->mem = mem;
 
 	return 0;
 }
-- 
2.25.1

