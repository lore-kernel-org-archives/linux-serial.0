Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011097;
	b=tvSqeUg4RdJ01onFFYyC/PJjcbCqk4unjQTNCqm0BI3/72bc09o2mRcoc8uA58ZfZv3o
	 z3Wjho+cLpuqAkxcDSDHYVhUwKK3h7tkt5kB0If9ktGySB+QBYKR1c2XnTUMOZxq6IRpF
	 C9FTJpQQFtAJio4CCkjWydzWqFA8fEl9fRtz5Z1TGdgbYkog2T6xxxFqtwUNqmW8pLrh4
	 beeFVYhFdRD7QynGJrrXUg/pKL7b0Syt4QkPufLgSAvRa8Q8LgOLg32pzlmDBYx0IY4Yf
	 k5o/xnqtO0G1hSu4lkWK8uWXq7HsNved7jst0oomKf0fEuTPB1Lv4Ng+5fIW5WI1Vaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
	b=U6/e9q5qHbo3MYpf/yocRbxIIhfdLymBsHV250zxTMM345lltktX4CVTv97oB+kF+h7v
	 cQ7cNmIYUVqk0+cR//bBZfMKdsypnbE+ecReeiIThfKBFhn7pu8YfAriNf9sz14K6u19q
	 WgmvGyTTNTqESO6FYbsE++FNIhkhBjDT5sJPlIpzGQ+szcpDAKo9BjrTTsBaFmrA7SSEP
	 DjWAOFvZauhvccXc6x0cRc/8BM4nOtLrmLgQTOwFhVoIr+3+rBjwkIlCbuK1zcQyTOOJO
	 xtIX4mWQVkFd24ilkKNiYKit/Xl32CBZGE1eHDYiJfVmldqhfrXlqUfu5ijGR6nvNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I/Rfv/BV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3263A606A325
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3263A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/Rfv/BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4P432013783
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=; b=I/Rfv/BVpQqKnbXO
	1cJiDbWopBy4FO+Q/4fxLRC3fb2JdoR4tGwuAJr9OSKcFfcFjH/beNr+Nym1ZWkd
	T6SukpR3Sow9hsK45mZ9EKDCRN1oOCPcg9yI3wQeSR0R0JeTWRxqhWHrsnknGR/4
	LqMXTN0D6Bcp5aUmd1P9ooOV0mvrXBkP9D2uzj1VCvSby1cvIzW//J/Buv/zVAqO
	Ye4w5WEnkbh6zES2eLLLnJiBdR96NlNjG3eYGAGc7BjZle2CH8BXtkBcqJcU/fr0
	nqYYqe2SVCYJ7/NT4v9sAO40SbQ1HUFzbQVkJ2VZxGEMjz0ztWAyyUAk+w+lEAp7
	r9hX7g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr656-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:44:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1051731a91.1
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011094; x=1797615894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=NJrif9O7xXGk7ZYnEU4xeSuIWl0GV3Mf3l0f/A5HU70N6GollGswQRh8+7P8j8KcG7
         35Jzt+IzweguMDf0tAsLIsHYu8RaFeGyXXPeJEDK+HwTLn6+PDRuFXC22gZl2ghDI7IR
         xUI8B4JcDzTqMKeMZKr1XNfaEHeFtgzbyaAj5nJNOub6T96q87a4N1YksOoHVt16i7q+
         QHQo0ZEoyjd42pYag0CTKirYvz+dOYcxjatyCAaXGgfeFhGU/UJ2zSge0F1oAJqYCyG3
         llkvl1opWXqGq/JdYJDYvZvLkR9GHJed6Q3VRaO+IRhayRtQonYBIHsL978b6x8CxBiz
         jqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011094; x=1797615894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=uQR1Kj9w+aIcCECihGCGfIz5TM0VefcT45xTUH7JZ77bNmolJNDrVACh0qab7R+xdz
         mB/5AdH1xTHQrYrfTMkWVsb63o5t4z9E55Q1Chf4z/vdXmEtMebHnyJkUqKc5UWvOxT3
         ga29jIG/S6vVea8dt5x0HOi0zkhKDyLeGSJ8Vd1fpgrbMHa4kouYFp8GZmxTKzjsgJuY
         LgqyqQ67Peczyc3WYtdzY/j3RkfJkWm3O8B/1VqNSFxXYUwXpPqiXGOzdfxg6aFNVGAY
         C5SGjks+jR/y3dcEjaCUkwsUjnxdF2JyuYI5q8E1tvZLri+1aPCioPN4cIkRwHcgUNaW
         Dlbg==
X-Forwarded-Encrypted: i=1; AL+hErEUNAjF4vlMiVX0cjiz0Rp7xAdbAtfPDpwyDYgzWrI0q4GTzWzP/EfyvnO9CY45aiB0UNalwe+YMgwQnjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBQY1ATLTEhCy8kImNB2V8/RfNrEEOwt6DjUEB/S5RE+8vQSfO
	Aidk+kBEtsRsQpb0d0LfQ6E8zT+Ck+cUzazNW4R2j8LoQTD8N2AWy3HbCSu9u7Nv9AiiY4wsS/g
	EFckp58dGIjb9Q7woHYgwCHX3a8wpS9jRb5fLsp635cD3wZxolqWCPtKg1HcOApImW3M=
X-Gm-Gg: AZFdTZfMvxfDT1WzgP42+WpwDYrGFvBgDl08r4/GOcOsNV+jz2xSv7bLPlE3iReTiuW
	Q5oRHwXcXGDImVETc7d9QnZCtesb0/iCl4aOWcxcQ2dYGq15970wbcMxBqeqrMssinU6NSTnF0e
	/3FRp+/9G4hYAtXa3T1nbhWMwRJKwfR0P/kWn7h2zqFFnDsPY3oDQIipiHpRyLRW8FYmmk+4WfW
	TSTEl0Gq3O0/oFEllTIkN2TrWzNuNAnW5TWGry05mKPkIddtVWd5xFui5jU1ia8qXfR1aVdMHwX
	Vxg71KL9G3S0XbB6+G91yraXx1S6YSkpbUCYjP/C2tQZcppDXyXUqdTiP3UMPI86yFGquO2l8je
	jxX5Q03yvkPC3HLyH1xblWqF1TUozybdqITJddo7cQzPHWy6oXq5P0o67sELRYmXNp/lDQoDsFQ
	UxG3CDi4s=
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661835a91.63.1797011093649;
        Fri, 11 Dec 2026 09:44:53 -0800 (PST)
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661793a91.63.1797011092865;
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:30 +0530
Subject: [PATCH v4 2/8] soc: qcom: geni-se: Add helper to set SE clock rate
 via OPP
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-2-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=2852;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=Q87ZR/zZF3rAXmu4RWaNE2QzKbYnG7j31baL3O+cmdM=;
 b=HefKnn6CGOLVoigVOupk9rORWIrMfb7WSTjaArdTNtLXHoPkFxxMNWm4zgdT2WULJtnQmJU7p
 20dZdObJxWhC9OaLsmqBBjXHNkZrVApUsVmfas7W3jJJBKstkUaBosM
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX4MGcjyeRWgnw
 i4fEOHVrlfOt4p9sKLqj2xKhJY70RL5wuC8PEeQZwWPtG8hg1VzYTmFL4AIs6/4NkHbQMcCz6tp
 fxLK0RJ0fkA39sLkGeDmkUyLvr+xsq0=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c3696 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=590DCAjQX6RtSPayVpcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: jzUdUEumW2JPSZxEOF5gxfW7uhnSEAck
X-Proofpoint-ORIG-GUID: jzUdUEumW2JPSZxEOF5gxfW7uhnSEAck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5AQkpaCr03ar
 APJnX2d4/j/nA7RfIRB/Ytfe51uS1i7TviDLgacvcT8GInUGaQ9Zl88WpYGxPQc5izOy9ZZRloh
 SyN8WAu2jatWIJPYheWqtyzFMJ5hxONkml6faPH0Mg+ym4AR4xk73H3/VByHsgh7BX/fp1JrzAW
 jOSQ78KPuKeNqHfEBpy9dnWyE3DjtGSDaRvJVDVdlkNxrgBN6jijy7M0QsR9kSklTQn5tU/ssVg
 /fSogGQTXdY8CxhffXHaqnKdm4MeyA6quimqqkBMFu4HeHXWetXQL9aTv8IkPsbqtLSkTt49nBR
 MD/IB6QgTJteoRjZLb2Ms802BxEH65tUAtayarSg58SFQen8IHcb2EgKhDI+vnfu+x8x94dQY+4
 w0A+6+QZ6+PpNTwjENGxWVbYEoQfo0g1BzkQqx9EulUCJdcK5UwAQYMN1Gh7EZ5i4D53LtdB55r
 0P63yZprDXADVJZIW3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

GENI protocol drivers need a common way to scale the SE source clock
through the OPP framework. However, the device that owns the OPP table
differs depending on how the SE resources are managed. For Linux clock
managed platforms, the OPP table is associated with the SE device,
whereas on firmware-managed platforms it is associated with the
performance power-domain device. This requires protocol drivers to be
aware of the underlying resource management model when requesting
frequency changes.

Introduce geni_se_set_rate(), a common helper that abstracts this
difference and applies the requested frequency through the appropriate
device. The helper automatically selects the performance-domain device
when power domains are attached and falls back to the SE device
otherwise.

Acked-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c  | 22 ++++++++++++++++++++++
 include/linux/soc/qcom/geni-se.h |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 06d4e8e56ecb..b9f6183b68fc 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1166,6 +1166,28 @@ int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq)
 }
 EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
 
+/**
+ * geni_se_set_rate() - Set the SE source clock rate via the OPP framework.
+ * @se: Pointer to the struct geni_se instance.
+ * @freq: The source clock frequency to set.
+ *
+ * Applies the given frequency through dev_pm_opp_set_rate(), targeting the
+ * perf domain device when the SE has power domains attached (firmware
+ * managed path), or se->dev otherwise (Linux clock managed path).
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int geni_se_set_rate(struct geni_se *se, unsigned long freq)
+{
+	struct device *perf_dev = se->dev;
+
+	if (se->pd_list)
+		perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	return dev_pm_opp_set_rate(perf_dev, freq);
+}
+EXPORT_SYMBOL_GPL(geni_se_set_rate);
+
 /**
  * geni_se_domain_attach() - Attach power domains to a GENI SE device.
  * @se: Pointer to the geni_se structure representing the GENI SE device.
diff --git a/include/linux/soc/qcom/geni-se.h b/include/linux/soc/qcom/geni-se.h
index e18e1edd9408..f836cb064093 100644
--- a/include/linux/soc/qcom/geni-se.h
+++ b/include/linux/soc/qcom/geni-se.h
@@ -604,5 +604,7 @@ int geni_se_domain_attach(struct geni_se *se);
 int geni_se_set_perf_level(struct geni_se *se, unsigned long level);
 
 int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq);
+
+int geni_se_set_rate(struct geni_se *se, unsigned long freq);
 #endif
 #endif

-- 
2.34.1

