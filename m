Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844758;
	b=ureWr9aePX6WjYMcIq5Bqi3AtVLhqzK/b5FNvXYiyMMAB6sJ5oRr3+mEImvTE4ANbIad
	 Pq0tyqx/gGxuhm1FOnGKqekGdZ5cRgM8OJa3B/F8iV3L1PYPiquv5yz5lbwNRIN9B95ir
	 NwoE9T2T2TuMLoouQt7pu4C+k5IkK3BnThaO+t0uINdRJH9Q+g+g4O1WGrOXxlVjIZaQU
	 kzz+K122cDdUfAg5S+iVn2ls+Ow9I3w+XmKmQ8MatyT4/VuvV4vua1yNOXKOerPofh0lN
	 NJPm8eXX9rktZsJX4q11L+RHn5oOe0yAK9g/b/wACVRDuJhz09Gf+5/PQzf3BI2YjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
	b=YXP0LKUh51vKvOU9mlH0Ff30XBPfTnPLQuwVldfgCZy39GFCmO2/xdai4jMoXPddt5n1
	 gEofk7EiO01tXFfB0ocnX0nNz2/hkhvRuCTZZ7ejH4UkjkeANdTXczrC4TL1p8sF/2t2o
	 Q8nXGLN0B2OfdjnIFa7Qlt/OjwMujS0VipIlSSGWGe+Avf0kL5sxDnGn8/x1NUhV+o7pw
	 V1oL4yh34TF8F5pom3dXReyXIzid5tjgnxmnYG4IY3QWR3lspIVEiQGpWSwwozfdebrNE
	 69h3ak1wP4g+/srckjl/8UolBQ+PCLhFw+7necSm5+vUoVL4I9wOelfprrdbsvBY6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158CA606A327
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8DGN513181
	for <linux-serial@vger.kernel.org>; Wed, 9 Dec 2026 19:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4Hg
	yInHjjvY=; b=T7atUdkgMfdUKxpS/q0+n274kMP6BmrFb5hMe9MoVKImlwRNgGU
	Xv9ZERaUfnwNY6voHC/qLrs7R1pO53CEYAe1eUGFGE/vKVyx9zfFBTQBuHUNpnlM
	Cfn1QgkHmbTA7U9DLrfXq9BCz2yfZPG0jYGgkM58nFCmW0yu0k+7Cvi48VCemVHa
	FGdZpGxe5R5QeNF1OCUUd+S+j0Kz0l2HSwNei+f+vJKmC3CqLYAD7By28aJmZ46U
	5pBwzPiI4nQkeScGLEUH5jRiOhhYeAwHxrdLxZ4O6sKZsE56pgf0D2pyvMzO/1ms
	rSQV/u0uCX53itynDlAp/VqxBAmwDeqeqDA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0bb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 19:32:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so977811b3a.0
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844756; x=1797449556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=IETquMCDE4GfAEeo/fFfnsZL6aYuqMxx65YScr4zhdf8CDgl5N3P9J/g04gRb1yIXQ
         Dzyexv7PWfXnAZRHl7CMVediS3rb9HtMVzZxgCQhxGUSe8+GTt+jrSTNRwX96125cXCU
         pvNI937rx1melJUdBpbBWNwFkcW7VnWTqGnt6VvLODHtuqh7Zsjk74i4eTdXpFzRNuml
         1ZMteD4J1hf3vOdET2DtXyKZ1tDxaGYgeyXFrebZww3g69bct7crNURsadrMaKg9Ubya
         XzR7gI4KjlUQSMHbb60ZpL9PW7/DN4BHBqn8Ra9Ll3jmu8rse3aZ+ZlG1p6YqZ6tR+RW
         rvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844756; x=1797449556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=dDk4dqIcOGLTYViER3kL5bbtJAhNxzdVGXUbPFSdWtivQ3cEmwvst2pvevbSEeEz3G
         VDAn2I/2ZHjPI5mk0N02fQU0z/RIP2fvJPz5KpDyLEni+uC0QCRLMgG5J11lj32Dr3ki
         UUhBXico+vBxUt1yc9yndp8OZgOcYiIghj97tNmWZsylEM8gD6QB2ayK/qkBReK1kEdY
         aRWj9mtWTm7wQnwbUcp/AezJ3c78E4diaeAw+FbWI2Q0tnauQYVM69TuVBc52bbDqBs0
         ZUGyvAN6ND4nFkRsl6968kT2274MGET8CAziiwFJOHFTpwIshrsHnaKB8U494v+8MFj5
         AARg==
X-Forwarded-Encrypted: i=1; AL+hErH/5ZcY8Puu97gKmc3w44/kDLpZHDcN31FrfFMeTOVMUmI3bWJZhal4OOx3v+vFv2h/pzSwWrwsWVdsMtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXo14GpuJn59bpx0N7qPtr1B7Vyx3ypkdFOGwRC8/v9zRyeWp+
	Zd2kzwRKP1/m18RuOWlxbgStLNHq4SwDvAiw92iEBnGufHwp4GAr7blXse8NeXyN8BzUfJBRjaY
	VpRHI2/m6cQswRsk9qycUNC1w2t57GkyC3u4rNVOFE9+yoHm96eIPUIhcng1/lZpDCVj8U3Fh4V
	w=
X-Gm-Gg: AZFdTZchRdAheZ7OL9fcsXK1G7aZ7+iZ77IVVDsO2+MwlGHMnclPi1UUZjHdpsuXjFL
	t33eVIWtzge7wyZ4eb1nyZE2CsSjddW12RL7+aLLQbvBsYrDb2JrtNpLB2SfahAlYLuoxogbzaf
	kSvtpc5jtDQ8Q9Dzj4+IiIO25ioHmPlHOCgqkRUV0PHKQJQuvlPdAwGOrP8k1s+/PH5dmfrIBQ4
	lMlE8j6+I6hR448uB/6Q96qMBVFghBjzhqIsrA2xW7IeVsfhRP9vjMUetRyEjn7Upwxt015MPkZ
	46uZpRgXLh3A02atbWLEZlT4XEi8/l6T7i0N8lGDyDCMF56cypyK71XrM+rC7g+Z6L0og9jzH/a
	VP07o868iF8TIHlGU+ID6HtzCssVtG/w0sAr+kJci3ThlZMwrhnE+z6Dlnl+g7rGpKBCzc7bb4I
	N8YYJWLwVBlDVfOgmkPLmYMNDmJ1ZqVCzCipvAggh0PDiXrPqR5Tjmkq8=
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946816b3a.2.1796844755948;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946781b3a.2.1796844755422;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d50d8sm2365059b3a.9.2026.12.09.11.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:02:30 +0530
Message-ID: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: x9rZJhVQaRaeJwS_kU-nEXNt09u_IP5_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX43Qjos7sIX+D
 CG3p0lyY4y/ba7YPNxk1qaCkG2XmYCej6waFuegzzcqezXWd7OGiDoMwMZ76clLokmaMBZcosQq
 TE/1JE23gBoEfo6lBFmrVDpZRTcnPRM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1i6JMh0Ip/hr
 uWhWYHfF2cSPGYX3pE2SnzyjNNMg+Ql8YjGmCbyoSbQ6lC8BswB5lBrqgwBsHH6KThJv4F69Wg0
 xGkB82/3Km2WgXCHx0oqwBMbNwUk7jofXgRMWvEgr4o/w1BL1vqpMf/VvzoiyVxIh/mbQuG8Ffe
 SPH3xv48ltgqqLsVksilLzf+t0F557GQirxyOnhip/xxP+fXDosUQKYdL8WA00+eA55P68EOdbu
 XEGY4ASx3TaauUopa6/afaZPcAeoE63vmctjz04vS+Dg586e7WCbacbhkI28bnbNWkpgy72Cwcv
 09m/YhDqlkfePg4ktz8F6W71N9/XzVm4EDfaNKPqFSVVa9VksD0mcNL+jihrAJqv8I7NNPIFY6B
 wudfXvmc5VXTWzDjtO9B3lATojNcwv+M2T4YXrJqOFWZviNoBWBQUc0xFywD8K72GiDNuGIBmBK
 WLEnPQpIekqPp1/3F+A==
X-Proofpoint-ORIG-GUID: x9rZJhVQaRaeJwS_kU-nEXNt09u_IP5_
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19acd4 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

Document the QUP GENI UART and debug UART controllers on the Qualcomm
Seca SA8787P SoC, where they are managed by firmware over SCMI and are
compatible with the SA8255P controllers.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..cbad726163e3 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8787p-geni-uart
+              - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8787p-geni-debug-uart
+              - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

