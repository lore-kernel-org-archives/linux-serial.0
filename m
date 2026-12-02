Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218524;
	b=rx6CK3dsUVBHo5kVER5vDZmNLMUUPJSGqk4JehRx3zl/+T4NTYpFx8xVGKFnOWslohBP
	 JpEORHYJyRf3XU2K7b7/aiXuyB4LYa4mBHwVN/FyiEoJOD+q9ynBlrF6VoYeFNmV5KDlO
	 g3W1g3XXmJXwsPl4uYFVHjcQbHshXhSKTG3VAeP3YqYEmlk6ZLRvMAVB23qF86ItC8fG8
	 1XE40Zon9HFzdQ8ovQXwg7UTgcIob8VuJPUiz55OINXFCv6EfmP1uYwsGP8y7s8cLTMaz
	 qe3b3yaYSshLtSUtBdBz7vIOpe6tz8crFAh8kl5EoCcsfm+SBCzSqDFhtLIPMlhVCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
	b=gQQb9mef1U3iZePxFpzJMQ+2eadD1Q16tIcU290ZK/Y7TOMcd2BLIzSucwL+WvLjMS+L
	 AxgaPOoXoZh84CXOXsxspdQ6ReBbqIfJXtaSHuBcmRseRveNZi4nahXfh1e/BoDqOPRBb
	 LZL4/4A73Z0B6mN01PC/juQo8eMgp3T/OOz23iKoLCFx8iiQAYWZ8VPZbKpcztILIVwLa
	 PLXiu7dWj0mHpZG+3KDun0M79VFxo8LGQdcpzdTF2Y4B9QSLZmMXtvEMDKbu/GAEvSq/x
	 guz07oIpVsZ/no+8vJOYDNUjwOFipx9aizGEjc9DRBVNiOaJhjrAxLO4YFeVXPDgVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8cpEXqX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B06606A33C
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 13:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B06606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8cpEXqX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BmLZv3684741
	for <linux-serial@vger.kernel.org>; Wed, 2 Dec 2026 13:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juh
	u2mjHNJo=; b=d9Z15W2gr8ojR1nzXZP97ml7L5Ufw7igWlYG8mYCGBqa5K9GRCZ
	ks9L6zyFxctFoZqm7zI2jYq881dfqDBBPZY8V4xGOReQjCrjAUZYf0L9KWMkoWSl
	VaQ3bDo7hwF2IHD7ZndNFzrxHPoalw8TXd/zHwhMPWXP7xhE6JrImHJCD4Z+PY+E
	1zzlZ26UWo3kD4uic9yYYNvXNeLKL9c1oIKIgm1ePAnjNhkdTBleSAnR6NyOevAH
	ZIiMGRmNsTHewHKnlC5q1VT4Z9864kB4dCmNgZeyE0f80nHuHiksNpOjzYrPRPR0
	JeBctXvShSXcRma/MoVFL27gb5HuCGlKMHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bsrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 13:35:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94967c6d4f4so1498601285a.2
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 05:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796218522; x=1796823322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=D8cpEXqXNxPF0YA1rbYMWjp7lht6apY+2zHJCmGgRSvvejKciVosMpgKH6xIYBumWU
         UTe9QSP+aZ7iUHor1cUX44mUyIGrDlnZfG7z85yiSRLXsS3WSYPqpZHwNkur+SHYwTih
         IHauikHl6g4+scGAnHOZi4om+5Zw4QaeepeZa9ODIGYE6dOKhVtwbFQc27z5XnSwxfoC
         LQWybfZ1Fio984l3SwCvF9yffbUxsyiD+hrWUYyLm5Ya3rbyI6eHuzNBYF1G/FTN/u/E
         kJasZcMI81Zc18jVX3c0CpEr5HZua0TUm///L1I1eNKKn/Pm3cQGD1cRSYSXHPFqJoTW
         UCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218522; x=1796823322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=n89eQ1E9jw8c0HZME0LjUOwqGKisJGGeeg42hIgsSoaz23R/ONxlr+9F1ofVPEVywK
         bVpSBiqKzMbgILg38OocSsp4dWHiEPvd+cUDWK4uD96gOSnGpggHR/A5GEHr6HTDxHIo
         88ZSMGbKrNvX3M+ZWyODy3khLPs3/9wb6DkwDeRPtFjdFYrOeykdIM3XYwZ0+TRklGrM
         NF0yDS9r3XVMs4h9L+NFvHow6TjMwdSo00I2VXMT38JPxaYfMYtZZjb183V/DvOXPRWi
         mH3bUKVt6jKCEdrscFpJe/OuZEn7Hy8ZiWaqn7UEdQHO4Psycaw683WdMqc9SbUt+tji
         Gm0g==
X-Forwarded-Encrypted: i=1; AL+hErHQ2ru/53FQACFn1DG2wmxt3X7DALP4JyqpmBXbfZjdWI6ckbAwFkvJfs6TBPoZWbblcVkEWrfqYTs/YZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d4MvGfxZbtb69NJfCraXSyXK70XIudwq4y6n0z6g6Qtj0YNDx
	CD7hsc71lbu5BpiGTNjshjNnxsfdbD6vnXhHByLRUC2IeoPfG9nOrH6UlIJUeAmpF38PKrPXtLF
	bAb43kSJ2vu9NL3sc07gNF/kOlf6JfDXLZaqOVkjvEC4JPq42q9RT0yFy+9MPZ1OgwKwJe4HpVm
	M=
X-Gm-Gg: AZFdTZdFEfg918IFWJ2Tdib73mQmWNtMkXWjeS8fNN+dj5+vYSH9+BvMAEwss6h/zoj
	05XI9Cu9ONKWjQQf/YzxbYim8ORzO2eUJDr2F+rtbKBheY4aZRvhg+QA/6aqWI8LtC104dff4iD
	niWX4EtWDBzUPoZauwymfJhqG17N0H/1AoOLyh2WM4hSwcwarGMdNewQqLxHPva93QcKB1SCG/J
	DYHTxwnMBZVTSbfGeKrvt0pSFx6a+/3L+n0qydaX6kgJWZ+jor4lqhOglZD7CTHPhMtWZfJJkgV
	9CK+OEQuU8WgfEQZl1tF0q09TAFEw+dE7Q6OUND4xZecpHq5N93fj8Azlq0ztv4qorbjJ0AJIxo
	icM83mNRAQ1e1k7fTDahzhxse3lDRXTtwJ/1GwSDwJ0GaDJraT2BGzw7+aXTKfqVHnTYXVaTxs/
	XcGvqvIkOxRSuJ1IlyqxZZf+iGpyOeaeyk9oFAJCCbpGCAFCNnfa9nFN0=
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838548685a.43.1796218521320;
        Wed, 02 Dec 2026 05:35:21 -0800 (PST)
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838542685a.43.1796218520790;
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm438047085a.1.2026.12.02.05.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 19:05:13 +0530
Message-ID: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: IYjcAkT3N0dmPpzAEth5TvpP2sPz-OEh
X-Proofpoint-ORIG-GUID: IYjcAkT3N0dmPpzAEth5TvpP2sPz-OEh
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b101e9a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXwPE+03cUQJ06
 if5fGOEnVP5zbZHIk6l9JZ3J84YHzQJ6Rh2L5XcfM6aobly/BssWTzK1NB5ZKWu2zFj9MTjXqRG
 h3uSSKG0W7iDzNARmyymm4zikdq/BpQA0PZpjPJuGhFkOJ5esNF/MPBNN33ZSEL5mXzAGC8ojKf
 Z5Raec6to+FR3xbimNdfLVk4f0r4miOaPtoErI98tpqUfwSSZzfHRdvx1ZSn6TxuMNcjc/AfM+M
 k6PzTzOMTUGCfJsY/dix4/Cghr1sPBDus1SAtA+7jslTX0qKkfv9h8XvDRpJCchs6or3epVkAgR
 Od//e2Rqj3F+nZIZt1TlWy7auRXp49z3mvDeH4J92QjnD16riwYlSUmTV/cUVLWiAGOvmHLj8Lw
 xby4jGPr0mkIMlBR/jNu1blyz2m8ix5nywy6DKEITwHtYzXMdyUsyYG8Si1q56uAUchWxQz0V/0
 JiESEwK9mruLbYdAjLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXxWqM2AyR+gbA
 OAlkVwsUD268Nv9jNpIDxSa70c7jBxK0YuaDN9h36sWMXTI9PZwcMP0stIlXkJ8Bs7+BLOmoSn4
 W0NQ/pqGSm4iv1GPSBfrumfnejqxUKM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053

Document QUP GENI UART controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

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
index 8496f822dfa5..89fcddbd6adf 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8797p-geni-uart
+              - qcom,secaau-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8797p-geni-debug-uart
+              - qcom,secaau-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

