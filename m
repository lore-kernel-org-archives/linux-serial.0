Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333628;
	b=YC8wl6QjPm7Bn+3BwbzQiv0PEtbnqGfzUmFnTX0ozOTvcjjCCkDZDhFoc7oJdG37HnHo
	 Ocf66PY0XVUtoBzcDh+wMA8LH2bLwCLjByLV775HUkZcUmdsKsRlvLWxSFVzFvj2yuSjE
	 wd9na2Q0YGponAcA7v5nWmWrxT15XOTQ3w4StWNyX8zZktcVxbifuPvtT1oPNFE09RkLZ
	 DkLuwni/osAD5kr/vk60UKDwxdqzVEHRe2mJC5gid5gGmNM4/JHm5HKrQ1w2ycHt+Wkzk
	 3bx29tocPIGqNsCoVK9pk4piboVJ/WVj36oOedc/z5xUbYgmI8Shs/POvcHBBZHC/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
	b=zybeJo63Z0UFrsE74HnO8+GWKNTH016ZSq3PZdfeefLstPpJmWLmd/yCP5MYp1jgwkAu
	 x8u8/XkBtNjiOFDyH89FoB2kD2PAyWOOUCm0fU/Ap5P2hkgdhAcihoRUyflYqmKoBw2po
	 51+DizAyPogoX5B3F0qYyoKwNO6zk/xFMo3dsaNkr6Abqk37E7U/q7brYTGgPrDQKlKma
	 f+I0cIwQQ4Yfsi3Ny6n7wwVHETc+18ACn7MBES+pMxGgo9/6VCUuWwYV06lPkWzTYxC89
	 EZydyWn2/VZzFqu3HoOFsE6NLPoQJOH+iKRFFw+7sczmvZWDnyZhvPoyvEM932oN+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvUduD4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6KKWVUz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3890606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3890606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvUduD4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6KKWVUz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U8tQ2434314
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:20:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GENTTRkxTD6AkWHG6VcCZx
	qtJ6lbaCOK2XlI//8Gr+M=; b=TvUduD4w2fnyi9sbEx0sN4ix/mBBwEFx9YbC9B
	Fk4/L3LulrdkV0C5k+YVA+R80RblY2HFpMJrKGsGpnB0Hxy6lMQ8sJw69AYkqRGd
	IOgIyc72VyDPOw5WoUpagUAjsnSNFfq3ctT13u8gUA+NyBX+T7HPefBpruiehb50
	Ihp5XYaieAiq8CSnL3QOJKAYh8kbN7BgMF61fov4ran1CCuHoaVlEyckdq96nHhC
	ZAJTdyjUTBETHSRGk/7B4+zrXKT9soWZR3AG7QJcdUgq7/PijpASAHTzc1i7rvsq
	ASl54deUbErvgGLo/OT3RdKSgrpLkL81Ws1KlkmSlM5LdYAw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1210-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:20:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso657089a91.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 03:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333626; x=1797938426; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
        b=j6KKWVUzUiQBM3farta2yZpvXL32VDZPN1EjRWWh5SVcqRiIgZA4L5FRiizwokXUmy
         HvBFZtDtDvY7DmEjc5QJmjF8rLn+RHwtRGskEp8g7j23pkNldGodAXN2ToDlbS9WHEbC
         q/hasHPv+C5Ggo3qn2CCuIBSM0+9TtKPwFh/N6skFTA9lyQuPYfGw9yCmkKuOaV0eL8Q
         lcazGWpLK+0ZxBCMXTnyISv5yhHVemTdNB8TfmYH8eJ7J8F16kCqIRNQRIucWWsgCuqt
         q5Hs9WF/XDiqmBuhw21awFBpOLsSoOZMGGJM0rJ/dCvQOVjmfHq99VvSjeO7FO3gExcw
         AmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333626; x=1797938426;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
        b=b8fL53jL0FAHbQ5QED+q5CM/SBq53O4+FAMx1hSDXBH2H3h9ZxPBYysGr5nLgPuCTV
         8rXO6BYpUpTYocq/YjqMOiObubJJT/kf9jxRrOntYpYY4TOhnXVTDcusojTt9MyZyFDF
         B7nRufX7T3r+WcODH3lCBC3ix6CFtIqYcBXZAzWYg94QegVcnMc6Pq1NygGEfhoyFszu
         OEm+9iDR36uKpo+38QaAnB7xl/yACZ6TepiwcGdcUjzioIFdIHjBZrec/RZjNieWMP0M
         OGK1IubYTGgTiGQZ2zeWTKMI2DNKJ2cQEWKMnBcYvN+XDsyGFUWhGXLkIdveH0h0rZKq
         Qx8g==
X-Forwarded-Encrypted: i=1; AL+hErHXVX0OvslSe+d4aj1cwH0kRjXoO8V/WLyyVfcBmHopOWNgeT9bH8Ot3KzpR3PPAJU10rF/GKaTOathaNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXl7SaUP5y2AP2KPUSv20KwZAlAeLOk9v06WaLfI2HK4M7tDl2
	TAxS2PmE5Qjnm/sALF8IvlL/8jox8+wUqw6N4K/IgONR538nQZOSEcy8vjFubhovdY9w4Cg+Gsx
	BhL7CFaF4vEb9Tr5nZrNOP3e4zPPwAZ/S2xiv3aLI8A7UEC+vIFu0VKTMF1Vy+XRa2OVA/Zi+nc
	0=
X-Gm-Gg: AZFdTZfAsYe4cQOgTZu2xYRT12s2F09UB64+Gx3Xw/ct7tSmdE9QsgZb7Kd+4IveAwc
	T2BqHcmfDQWE6vx8SCgxqDHFO6Yo03MsFMF3+WovuO1xT4/eeShZhrguYGlYsLgOT7wOGtITOkr
	V59AdLxTPJnx+G0y+vvpZQx+RtxzL1H+MtYvgVgWdhRNtZ4l0GPPsMqKGO9/MzlhBDSX/ip7r5n
	C4qkiua/okIrGJWcYJ6CKDNUhnRMrniZqqTDdFNWlbOdd/LniHKCsDB4Nz4GCEi1+eszcRk1lvW
	GXCMBzdVMaLX1Sj78vBjKQclvuM2YPLJzISYxiYeglDXv3ZqnSb4h6o0CEdJb6Lu0ZABitjePqz
	CV7lbqpOXxQHA0Cnwla7yZvblPNAJO031iqQayM5CdiWwOeENPpfsQpQ/CZuLe5nL911MzaBubc
	KvIfGP84VzkHsvpICinw==
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1556923a91.14.1797333626009;
        Tue, 15 Dec 2026 03:20:26 -0800 (PST)
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1556895a91.14.1797333625377;
        Tue, 15 Dec 2026 03:20:25 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm3559976a91.15.2026.12.15.03.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:20:25 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:50:11 +0530
Subject: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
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
Message-Id: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGoiIWsC/42OQQqDMBBFr1Ky7kiiVklXvUdxEZNRU6qxmURax
 Ls32guUgQ8PPv/Nygi9RWLX08o8LpasmxLk5xPTg5p6BGsSs5znFZd5DcoYCF5pnJ2dAkHnPBC
 Cxx5MHGeIygcouJFFVciyrBVLU7PHzr4Pzb35McX2gTrs23tjsBSc/xx/LGLvHUrBhfxPuQhI1
 7Vl3YqKX1p5c0TZK6qnduOYpWDNtm1fIazN1vEAAAA=
X-Change-ID: 20260927-add-tracepoints-for-se-reg-dump-uart-30d93639447a
To: konrad.dybcio@oss.qualcomm.com,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797333622; l=5573;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FKx6KwpQtzBekutD8FLhmqWs18mNBUiZwNh4cLdZdi0=;
 b=18LeCC+hBeox83EuWdUqV7E5v5/EQHlnzwco0MjcEmgy49SfUa/dflf6H0mJI1XeRgGic9U9n
 o8KjCU+JvQTCYWakYwVgCIeXZWMEk/SpRU9jHJqVW6cTce5pj1FQZru
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX5TQz5MtxBRfG
 I5Cdu3uxjQHDufojbwOCiEVjrI+wQDYFwznBeBHyw3ZixeT8tndnJiz6Jj/xeh01enhmG18jfgu
 aCSgLksCb+vQFlAHSsHh3FSOC/WZPMg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21227a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=iaxmmE-K0EI1Jg5SD7gA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: vm6sSwA22ZNpmuzCFsZVij2fWxagJwX0
X-Proofpoint-GUID: vm6sSwA22ZNpmuzCFsZVij2fWxagJwX0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXwpu9xpYZ2Jbu
 oBd63/4s/k1YnHRKHu8+mRSm8FQhyWdmuYbol8JTfU4jkD3cwkpy4OwTE5O2YyG2BuomJ+Ygcz1
 xBvh8jfLXZMTZFlS6XkcVjw+2bGYhbu0H8oekrGQhjWxJ11XoEcu9PPiv9kIi4wnkL5gtq8FNmf
 fDGct03Z9g5Fq8zKepuDUgMO+jZBcRkyON/adQTNzOKVJhj2zynzKvZRwufFpLwWVH3kUEdf6cR
 vxc6jwm2RppF2pbxY8dzvPSm0Z3flUHdsD0mo5Ax1fYbWOe4loB9UyO9kZ55qhJNmmWj+MSNwbX
 HoraJB/y2CLYJM6Fsy2PxGkc6QlukZMTfwVHbzl7INjqQmdOvMgHBaW6ZbaX27N0yx6jQ0Mp1F7
 xAFVMcrg14dW4lfHLVdnti9o3p9wV1Wk68LKDhfDf3AZdOgbYKANx4++KQzhcBUs1717WuRtDZz
 fcnRJVYAQOwavjkNnmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

The GENI serial driver reports various transfer failures such as M_CMD
abort/cancel timeouts, DMA TX/RX FSM reset timeouts, RX FIFO write
errors, illegal command interrupts, and DMA parity errors. However,
diagnosing the root cause of these failures is difficult as the hardware
state is not captured when the error occurs.

Add trace_geni_se_regs() calls at critical serial error handling paths to
automatically capture GENI serial engine debug registers when failures
are detected. This includes M_CMD abort/cancel timeouts, DMA TX/RX FSM
reset timeouts, unexpected zero-byte RX DMA completions, RX FIFO write
errors, illegal command interrupt status, and RX DMA parity errors.

Also improve error logging by reporting failures when M_CMD abort and
DMA FSM reset polling times out.

Dumping the SE debug registers at the time of failure provides additional
hardware context and significantly improves post-mortem analysis of
serial transfer issues without affecting normal operation.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v2:
- Preserve the existing WARN_ON() check for illegal commands.
- Capture SE registers after detecting an illegal command interrupt.
- Add error logging for M_CMD abort timeout failures.
- Add error logging for TX and RX DMA FSM reset timeout failures.
- Update the commit message to describe the additional logging changes.
- Link to v1: https://patch.msgid.link/20261019-add-tracepoints-for-se-reg-dump-uart-v1-1-1fb47b1605b9@oss.qualcomm.com
---
 drivers/tty/serial/qcom_geni_serial.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..aa1d6c4d06f8 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -7,6 +7,8 @@
 /* Disable MMIO tracing to prevent excessive logging of unwanted MMIO traces */
 #define __DISABLE_TRACE_MMIO__
 
+#include <trace/events/qcom_geni_se.h>
+
 #define CREATE_TRACE_POINTS
 #include <trace/events/qcom_geni_serial.h>
 
@@ -811,8 +813,10 @@ static void qcom_geni_serial_stop_tx_dma(struct uart_port *uport)
 	if (port->tx_dma_addr) {
 		writel(1, uport->membase + SE_DMA_TX_FSM_RST);
 		if (!qcom_geni_serial_poll_bit(uport, SE_DMA_TX_IRQ_STAT,
-					       TX_RESET_DONE, true))
+					       TX_RESET_DONE, true)) {
 			dev_err_ratelimited(uport->dev, "TX DMA reset failed");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(TX_RESET_DONE | TX_DMA_DONE,
 		       uport->membase + SE_DMA_TX_IRQ_CLR);
 
@@ -923,8 +927,11 @@ static void __qcom_geni_serial_cancel_tx_cmd(struct uart_port *uport)
 	if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
 						M_CMD_CANCEL_EN, true)) {
 		geni_se_abort_m_cmd(&port->se);
-		qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
-						M_CMD_ABORT_EN, true);
+		if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
+					       M_CMD_ABORT_EN, true)) {
+			dev_err_ratelimited(uport->dev, "M_CMD_ABORT_EN not set");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(M_CMD_ABORT_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);
 	}
 	writel(M_CMD_CANCEL_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);
@@ -1006,8 +1013,11 @@ static void qcom_geni_serial_stop_rx_dma(struct uart_port *uport)
 		qcom_geni_serial_abort_rx(uport);
 
 		writel(1, uport->membase + SE_DMA_RX_FSM_RST);
-		qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
-				RX_RESET_DONE, true);
+		if (!qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
+					       RX_RESET_DONE, true)) {
+			dev_err_ratelimited(uport->dev, "RX DMA reset failed");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(RX_RESET_DONE | RX_DMA_DONE,
 				uport->membase + SE_DMA_RX_IRQ_CLR);
 	}
@@ -1048,9 +1058,10 @@ static void qcom_geni_serial_handle_rx_dma(struct uart_port *uport, bool drop)
 				DMA_RX_BUF_SIZE, DMA_FROM_DEVICE);
 
 	rx_in = readl(uport->membase + SE_DMA_RX_LEN_IN);
-	if (!rx_in)
+	if (!rx_in) {
 		dev_warn_ratelimited(uport->dev, "serial engine reports 0 RX bytes in!\n");
-	else if (!drop) {
+		trace_geni_se_regs(&port->se);
+	} else if (!drop) {
 		trace_geni_serial_rx_data(uport->dev, port->rx_buf, rx_in);
 		handle_rx_uart(uport, rx_in);
 	}
@@ -1223,6 +1234,7 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 	if (s_irq_status & S_RX_FIFO_WR_ERR_EN) {
 		uport->icount.overrun++;
 		tty_insert_flip_char(tport, 0, TTY_OVERRUN);
+		trace_geni_se_regs(&port->se);
 	}
 
 	if (s_irq_status & (S_GP_IRQ_0_EN | S_GP_IRQ_1_EN)) {
@@ -1246,8 +1258,10 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 	writel(m_irq_status, uport->membase + SE_GENI_M_IRQ_CLEAR);
 	writel(dma_tx_status, uport->membase + SE_DMA_TX_IRQ_CLR);
 
-	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN))
+	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN)) {
+		trace_geni_se_regs(&port->se);
 		goto handle_rx;
+	}
 
 	if (dma) {
 		if (dma_tx_status & TX_DMA_DONE) {
@@ -1270,6 +1284,7 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 			if (dma_rx_status & RX_DMA_PARITY_ERR) {
 				uport->icount.parity++;
 				drop_rx = true;
+				trace_geni_se_regs(&port->se);
 			}
 
 			if (dma_rx_status & RX_DMA_BREAK)

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260927-add-tracepoints-for-se-reg-dump-uart-30d93639447a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

