Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011101;
	b=fxkHCILyY6Bh2N3zM49Kyi+eTR8b1N9BQHivHsFgnIrE337thsP6DKah3MlT/uoJx8NQ
	 oXD4yOM07hCpZ6Bt1+Hc6OXG7aUADGjrzFU/H1QZP6a/L3ZkzjbpscLDRCM4NsRZazQpc
	 mGLck5+Dg2SxE96HPd427r4RWfW3WLqvncpE3sKejboc8VsDVAJbLdTnDeHINttNMi7Tu
	 WStWazvaldm1OJTsjCbteHmuGHnnISd7WFYY8takIjNNEaFeuId7i7w7f9l11dhLJhAPP
	 ii8wrV5xb/ROFdgnR3M9h5FxaP9nmmvxKusKJAVuvMljMgbM6zY97NCxQ3MuS80f0FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
	b=OE74IjZwmRKVOLa/6jpCjSQ7p9kvXp55/pf9+BoXhnjYT6dK09ze33L1d1NkNq4pQGny
	 O2YRwbU9t8hzl6dmmL3Ieto+z9PBN4ZtJgOvFqv3Gu8aPXvethPqppgvuScjJm9Wn+GL0
	 WKqIOvNnjMc/p+Pdixr7iSOLxAyYFfKh+eVEXObRmpRii41uWG5mj+4OGpgJar712XTLz
	 pbzdDo+CHSy9/2K0UsdO8HMVY3oywPSv3fg1I3budtqZnt/BZmdfSiJ+sQRIuoRTXmAsL
	 PTzduUXFFI2GGEU4di92HYR/VlwJzabjSUeHc5mhI6Rt0uoYFa/lce8wJIr/KKkivBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEC6606A325
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEC6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuWHQ297997
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbs34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so903384b3a.2
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=MdrmkeBq7bHd8w8bKY/VVylxN0XvRv3usRAbblkl27kdo3TQGrb4qDQc2MVxFJwtzZ
         iMY5OOCNH9VPqQTlLh72qDkcaBd1hLI/G1cT48FMCbbIIWGrn2kObXTCLOdN2pubZhG6
         OnxfAE4blYYy9heLP4U9XPmEMlA8lFBDd6yVdv4Fv+kXBbCYg4B9oe9i9qkw4HCDOftK
         rvmaz0bPxmt9Er07HC19W//zZheSj7so7P/fLW0jAYhP3NfY7YsjYy1eGqxOU32L06lx
         jgvwmBRcXBR+1zLTMR6yPwKuAwSyoZMULwAS4boN7riU6n7BYPv5N5R1pH1qLosEtaEJ
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=qzmS1Whhygj3ASdyF2k1NDtUwC+SUek2K41FpXA/+p99Gb1dwKB+1lTVmfcyTwDP1y
         AhphQ/HKKRPQNOSfC8iFQ6W9M3WdEQuA7rAPxyszLI8lbDiuCPVpLXdjswUCmxml2Es+
         qsIbZwcS84TQC7f4aF3PmYTOe+eCHRrV5ICQ7LVsywEzM7EZdrvDg3UMSHTA5UXAc/Vl
         j3xY3UYqFmOXtx6neG+g8Bk2DOuj0V3CYP22Mi5ODP9/uF8bvDASn6MSpkQ/Kb39+ABX
         hGW25CxgEOrZYSCQKxuOo3HvvaZZ20OuX6zlzDaQWapltuLmZhyNlG13ThlbHyDOInAi
         EodA==
X-Forwarded-Encrypted: i=1; AL+hErEGRFkGo2UieoMR27tR3NwRSHs01uRuWWLNv9tfbWBjL9tO/802xrT5rh/H/HMgz/OYmhBADPJaWRyumsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjl2+HW8JrrwtxV28kEZcsXpntX0SFpPVtDBpnXgHs6+8+XoBD
	THlh/uIncAg+UoP25Jzhk9sTFdBq3JzVluHG412OFcR0ol1bVxgyOIPoRTj4MsRzGYTbnN8NWd2
	iw/kYmZiVzbOWfl/u6FgLe7mJ75FGo+twSSTmCWjqSYcJmlfOSA/rDuKph8vMJVb6Z1A=
X-Gm-Gg: AZFdTZeSXaHTModVzm0WVAUI3JorEBUiWG3O8G3ZuOYIHC/zsGjKduGD3FtZOJzFfCe
	NHN5J7Nzps+0QIt450yQGBDdOfn7ApCDML552k7PvxkEmQs2ZVKzvj8pQMU0mBSkoEmMWKCS0Ch
	eGwi+Vdle/cg+A20LvLsD49GZbPnfBisUXw6sewQoZ57HyzTJQtoofZ0NdDGD5NNxns6akILCCG
	KHymUn2DT+hVa71sUAdkBEd/+PpOZDEe1rMJPaMC0nSDWrKMlkewWFJVlruBBKrop7OLEsUP1ho
	gZPSf2FY5Q4XxUg5jPvfsGerqsgfx7t9KBuG1Q6W/5AM3lusVXD9IF+Wh3R6biH4xLT6LFp6DfJ
	LbDSvCaLHLJ8RVevgUgHpJ8BGbbMviWq6nv5/fmthbdj8E2FW31LOJxwK3RGDVM4VMhr4eAdt/P
	E/jupTc4c=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571890b3a.55.1797011099697;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-ORIG-GUID: uUUiS2qF5UI5nxYb_KyrZtbAHK9-m1x_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX1LWYSRe4ZWwd
 RgtxLywVL+uAjb7snu5JtoOb6z2467igsu8ysU4q1BLk12ZP8AiNNodQYqDjiJ4F4um6Q1iR0+O
 j+rDibptw8w8xBNQXPp0tw6rJ+tGgHbZ48UntvotJcLx/YhezaxzkBM8TtkrfJpyqUNKe3O4fgE
 UghDdy7Qw1MWURK1sBYuU27oVGOEBZgQckRS9ucdi9T52ktJl7zoRysyB5YR2oiSFVqcsagrCmH
 0maeMAFrZvrni074UerkjF9IU2K5rTI7+pnhK24LuHFUFwMCrkp4bvRDPm9jCE/K9naXLMhD+aH
 YV0hax2tKmaYovJsrtD13RvxdVAJWod3SZMaIDL4v9sTPQodmjBM32piEbFY7hVIna9rjTpu6xy
 iMosN/tJoQt8Vjs3D5o9n1sXti0XKpQFu8IBEl/gEf0wlzLNYPvVLf5vt9l21QO9XMgXM/sW2kX
 Rqv9S5XEdoeJtUpTxmA==
X-Proofpoint-GUID: uUUiS2qF5UI5nxYb_KyrZtbAHK9-m1x_
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8pyFeAjgxw0n
 Q2FxKtlneDQrfa3OKs21hUsP/Y713SZ7537z/23PJj6/Z0E4fXxVbigtscdJdQgfRv3a0gnpkjB
 sct26P7ZeMSEKb0xzwVQ1WcpSTLIHZM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1

