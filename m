Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452549;
	b=vqjBr0cpzWvtITYqA9qTv3wEFlZAXrq42Ct8QVD86t/nx9oBgynLzemqhM9EFFwaJ9nU
	 E/K9ANJOAhFV2FmP+MxWhDR/gs+pzCo/hPz+0V4f7KROotwT76r7HA3IpGQda0FIt1+Ie
	 PKMJ4DI5j0I8/TejOQRHy81YV/Tgctw1hKIrbFuwAHQwCzVSYQdsF/4IICfC1V7jl2wLw
	 iXZPsC6ZUyKz9FPgtnnQGKAMMotsr9XB1vdAC/7tIRbqlgwnGJ77Lvv9xXLkEsvGXoKlC
	 iMeYSV1FhJxji46oG3Mn7V5XQm7xNsuRm5lTpgdvEUDGhlaq5/ZaDLp/zc2sb8BFVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
	b=rkZLgoY+ffjSTpK76ZKGoVUhaZzkJHrk7enLkytZYaJammFor4tviMcv3c3sEPOhijEH
	 YobCkpWtx+5TKmKa8yKOLjmz4vY7FlZAIaSIFDCo8Z293K54lLlD5r7kJ57dgxbipV4Nn
	 DHjFCITXmyl3ELV8mddmKMpfHKgRHMMt0rN6yhCCR9AyK9dWM3wYmONIY5quwMlmPb3AP
	 Tg/du06KsNZWaRCbOhCJrUCV0PWkdHbnVRP5WdUKwBkhlMO+kpLYElkSbKvlztE6xwbNM
	 NhP0eBTmoUqOsNp12hX15wHRK5vwsXEsLeVAhSk+y7j31pFSZ0jCnEZQ7J5aWrUJdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHn4w1Gv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BB2606A330
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 06:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BB2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHn4w1Gv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2649894eec.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 22:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452548; x=1797057348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
        b=yHn4w1GvbZnx3X5tVbJojoJTnsucR3NISZ05p/TwN4WS+Zq9DxO5S0Cwn/b1cvnKFT
         2qpnZHYLjWednXKx0E5Pdp7Jfu1KMhVkkrKhtmlwN1fI7Py32zvSxXF+JluR8XfofIrR
         ObszqfqjCnHb8YBhtz2AsRUoR+/1HSilLze7esPDnOdRVhGLCf15QnEdW01QAKUT6ZFp
         jgJmHAmdvY+IY0sE7zZzsIKUaqm1H+zPZ4U8Zx5ERebj3hUANRLr7jJ7lV1e8jQAJLL6
         KVJe6oJyaU8H6kEpfT6dkUY8QJ34kaMJlau+WF8oIUmxqApMenaj04rv8G0tUYy94cwV
         3CeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452548; x=1797057348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU95cFkSAn69TuDw0TbCdkBN67NMzMRSRJdSDSIjX+Q=;
        b=14FW8SbQ1mRioWsp06hAwegM3FdbaWJlI6nQ7ERwKCqEhvm/0NMig6e1SupoFD5x+k
         2UiN/LS5rgWIvNbmK5PUwVZZvqOxbHkUyLH+qIYa9wp99NQb40y9v8N98b/RN1VDdyIX
         69inYDtxU8AYvPIwoQDn4BELwSdJNwBuPu/U13y3MB/5d47w2AHrSNw9+doQu+ycZ199
         eRiIQVrvX6ue8+SqRPU/IFeDBzCMNxtCoCHLuZ7gSQyglNm0HFPKMuPQ9YC19Pah6AeT
         UPGr9uBdm2bqQtHklOgaShlJnu0Y5snR0BQxtlUXjwfDDCQLdW4+1222gAygxQbrseWd
         YkEQ==
X-Forwarded-Encrypted: i=1; AL+hErG/i84P8dxlZDmTW8XnPCFnXQdTbLVeqCybXEj0iUZ4vtRat9pThF7eww0ujKL0UVQDudzHQmq/v2Jma+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uErbD63FjeOiehbYpNBeVaa26foPPvIKsMYwkVMUQULdtpOLIAD
	+G+bLzvgXarfkph4Qw8kSJSsk6+3eYjn5P/KNzqbhRaih3rYIO3kguufAeUHw2zp
X-Gm-Gg: AZFdTZdaKVfCjqzZyt34BZpxifqV9rLb4Dlu+skPzjvpZxg8ABLkBw5Bmxgcr1tV4Xa
	cOKE4KPWUZKaMW1qBTwrZggyQ+GZFVANVHRMWk+W2PAkyZuEJ6XMHwum7DkYLEQM+8lmFUzkhcW
	/P1au+ErxryLX5kZHO0FQiZDLo1y29vShlG8Usp2AxREaGEdDYOOj+xMqR13Wz3K3XDGVPshptr
	wTWfpgKLR4vX0rqVwc9VGXgkzltt80WQyhlG3luZTm9uPb5xdp7PaeG5Pa+L4UE4e+vbfTHlK5F
	7SDkcp3LYhuEz+mlR0f6li8MauT8C8KaHVHK/7htFnNVnL+eQld+AC8Ay+PsKfwj/KPev6dJdhL
	EFEAT1jk2kvbhSqz5Ooa5Jngzn4LBo9zwTjPA28txxAEHtI32iFbc7/ByASCYWRtGhZPXrzvcTS
	HRghvUTfKw6DDoSIDW8nNqWwEted7OvFrwUoZP3+1dp9vPlngW0TRHjvhV4EcD71Bsy7ODQaRZ/
	uuaX0QUSXTVlbjVOi7YueXpX3bSvCIyOZial4e4/5U+4CSsluZ7XeGHpsREExzGWdvZ1blv0enB
	Z7NpyjuWwRBMHlyRpVtW4F+XVGUt/RTln6qZOwj+QjMDg1WkTMlYKbirsU+tOMAR5xY=
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id 5a478bee46e88-3875216043dmr3461551eec.8.1796452547855;
        Fri, 04 Dec 2026 22:35:47 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:47 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Fri,  4 Dec 2026 22:35:33 -0800
Message-Id: <20261205063536.2519566-2-praneethb2002@gmail.com>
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

hvc_put_chars() always loads two unsigned long words from the buffer,
16 bytes in total, whatever count its caller passes. Its comment says
the buffer must be at least 16 bytes. hvsi_version_respond() passes a
struct hvsi_query_response, which is only 12 bytes. The load of the
second word reads 4 bytes past the end of the stack object. This
happens on every HVSI handshake, when the port answers the version
query of the service processor.

Copy the packet into a zeroed, aligned 16 byte buffer and pass that to
hvc_put_chars(). The 4 bytes after the packet are then zero instead of
stack contents. The count stays packet.hdr.len, so the service
processor sees the same bytes as before.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig;
    powerpc pseries_defconfig), clang 23. checkpatch.pl is clean. Not
    runtime-tested, and there is no reproducer. I do not have this hardware.

 drivers/tty/hvc/hvsi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvsi.c b/drivers/tty/hvc/hvsi.c
index a94068bce76f..ec91ee42ad8c 100644
--- a/drivers/tty/hvc/hvsi.c
+++ b/drivers/tty/hvc/hvsi.c
@@ -279,7 +279,9 @@ static void hvsi_recv_response(struct hvsi_struct *hp, uint8_t *packet)
 /* respond to service processor's version query */
 static int hvsi_version_respond(struct hvsi_struct *hp, uint16_t query_seqno)
 {
-	struct hvsi_query_response packet __ALIGNED__;
+	struct hvsi_query_response packet;
+	/* hvc_put_chars() reads 16 bytes even if count is smaller. */
+	uint8_t buf[16] __ALIGNED__ = {};
 	int wrote;
 
 	packet.hdr.type = VS_QUERY_RESPONSE_PACKET_HEADER;
@@ -292,7 +294,8 @@ static int hvsi_version_respond(struct hvsi_struct *hp, uint16_t query_seqno)
 	pr_debug("%s: sending %i bytes\n", __func__, packet.hdr.len);
 	dbg_dump_hex((uint8_t*)&packet, packet.hdr.len);
 
-	wrote = hvc_put_chars(hp->vtermno, (char *)&packet, packet.hdr.len);
+	memcpy(buf, &packet, sizeof(packet));
+	wrote = hvc_put_chars(hp->vtermno, buf, packet.hdr.len);
 	if (wrote != packet.hdr.len) {
 		printk(KERN_ERR "hvsi%i: couldn't send query response!\n",
 			hp->index);
-- 
2.25.1

