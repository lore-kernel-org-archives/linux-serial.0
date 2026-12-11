Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011108;
	b=nokkTw5jFpJlPobggYd4hP1GJ+cm0lkGkDz4LiAeFGc78Jw+Rrozo/JnzMoSBFnZ3mcH
	 sAdqcT11cdcJLgR4D7IJMPcKkadWTtoOZ+mmotfhlfY371NPAKDH10D3grdYRADHc9fDG
	 ePsISbLsibRjUn79gveOhPGVtG72XgD6LFOXfnMhrv/1kcEdkGoHpfJkiLJ/JOLkJc60g
	 axq79gu0obEbOaZrjOPvQlBoxFxJMwaa01gBxlewF8dzGylmpnQEp/MjhoWSAZEoJ0NkF
	 6+E6tK2wngaglXcarPeNNi4SltUHI8A9oR7yG+XvyBmk5KlZIGyQ3DnRp4Ni0E5BARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
	b=ZjVAwrvikU3xfRxPSKdsj530jg8huZTDfOU/XTXaVTprMaW0hML8HNMbx3sMkAk0j6U3
	 O4TE01XSSAioe1dtLbM/+2g5u75zarmj5hvz2FUd+4xxUekmd1a4BCzZ1uTWebkGjb/+h
	 /Ow+CVTbQRPnrNF31ew9J5wfdYObEeLXA/JzlCfCz/iNGW6hTwLjeMQXbUY+zkEx97Paj
	 hnk/DaCFqx7qYalLtUBkMRURpc9IwnxQ/rhY57FmJDQX+IlVKbTCtUj3yXeutZ4khw0Nm
	 oju+ff5uGfydoavuU+8NmKuqh0vCSX2FM2HB9bWOSs3lsBjN5qvclgj0Cll3U2U5BWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Za0L/TqZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF0A606A329
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF0A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Za0L/TqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuL6Y2579299
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=; b=Za0L/TqZw+odzi9h
	Nv2uUr9wBdsejd8TQAxOK5x2WqjUONCgziot8KGHHrmjLLX8L1UCkj53vE2WBPLd
	Ve83y9ZzT7GjhaUTOuEQJGN7o5aE8kMdfkr9WMES0mZBeTddCfO6xZ0poOxL+gna
	QTyQzl2sBlZh0uNTy6Bl8lz19gg7lbXzLwct6E/kInGtkc4cSEKAAs5Vh+p1/iTV
	OZCY4IwPLgtrzkw+YhFvY0a8Zwxx1F131XeZqhv4ARpCcSAVKIxUjva6O82uSfGi
	QbncsKKctrwmZFuYVOaXCVHT6H/DWDkf+qG+NupgaD3K7YAg8VdVVCFFFF4c3BuG
	1LktUA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukjj92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 17:45:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so951458b3a.1
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011106; x=1797615906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=PR3x4ruw+UNFMI7OfqmHHZHW25+iYOTzsnyhMYK5r+Zmi6nU3O+fbnNYjBkdhnnipH
         7aCgT6ZZo9+Vxz5Y9aforXAsfg+YWG7BOXCL2+Ohn+TncFDQ34ypDhZRrC4M4cgkEDge
         S+qGrSD6n8MsHa8NDupGivABhzHxUxvtlwReSZi0B/ouzm5uIjNe5sDmHG9FlH1bcCh0
         DPeGAghmDFXwfLnnPasLZlQ3oXjxXhIHkV2r4lNxlE4VKeW1HMhyPdfo1Wcd9nT/oLDw
         lne2EwwByU7q5I7ZcLZ0goG6FS0PU/t6mdQ7ub9nBcmo4b7pzmYe314JWLg1EXaLVicY
         do3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011106; x=1797615906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=YxmA2SNi9JxO9VlNw8ybjom7K9tlnl7bU9nE3uWuh3wSAlGGMO9zF2R9ULzKieQN/3
         K+nqHVjTeG/zpbN+xtRfjf8cR3hGpOWAmdu+vqZeaZZNXbINy4vLuXSQIEL3jqQhPwUJ
         TnO9mKwsLafL7v42wqm1z3vQ86T1heuhMxmNn4p2CMnLr+gXG8ksCsAKFpYMKdK2+qmK
         U60zqEPMSsoHel9vF4qetPKpTUegD4RqJtzza3EIRRbozv9bYvMWVuOhhTuNjlGXy+fp
         vVUmmiHx7mf+9QKIdwmHY7LJ5OuRmyGV7yXadDRzeoq6vNVz/TmquwrHY3suuDotoAwe
         1j8A==
X-Forwarded-Encrypted: i=1; AL+hErGcDx8nlIVf3WJaOfQOuabTEH1VzQL/zXv6645cmUoJQZvpDiBF6URCyWljnV8Xh5NMZnpZyzehmCWwcxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCbuqjGDMCFwuTZVYf5LxdU3YmGhNgjwm0b3xr6/v43LiGbBWQ
	PTq+Q9sBRdXm0fcg70y5tZeeKuyqw25D29EskCS0FZyJwrB97a0MbW4hfzvlAgofjAQDwHM2xTL
	L03Tf6nr+dxNLP8luISuFlfFwlDXm0QehB8I/k4g30to24URMbIT3Zxl9O5JrlT2QQm4=
X-Gm-Gg: AZFdTZcZjJrLUZHS/6r7RroD80qKLa/Fj/AsL6vuSQAKmRGR88s3znAd+T+uFru1MbW
	fmZ5D3gh72foqzloqRoW75tzJHHWod9NgmFekMS0FG9QP1/z6adbXy8GkaRZkECkU3uWFAJgShD
	MgSzH8RhmdUAoWsPxBhdq2BHZATsYeeY70ziiVB+PNoBlSMu2pF3zOBeWyAE3SERffSAfyjTQyX
	U4A6XN1u9ly4DUhVP50sPfQUuXrCJenEykvTyOuB1HP5KBejt1fFHzh3Y0l3OhBGZqt0iOx/jkN
	H9Y3PgmaWW+DOu/0xCwzpk/DnHu4miMj5Wh++oUFHSd8b4+ZjNWe4oH83Wb0Xn8SQf1WTU/sS5+
	yWlXef0SPG0NBDG5NshHFtpyR8d0rhwuzsC/6wQhgKYXHb0dM0eQIwJRAjEYSyUTDYm4KmXj8FC
	nPa1loV94=
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532518b3a.0.1797011106118;
        Fri, 11 Dec 2026 09:45:06 -0800 (PST)
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532483b3a.0.1797011105343;
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:32 +0530
Subject: [PATCH v4 4/8] serial: qcom-geni: Use geni_se_set_rate() for
 source clock configuration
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4422;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=bkwkKvYTCa+dTX2+R4+Y3Ekt1OpKfigCi9LLYaFDkPk=;
 b=iZYvKcLTuF5knhqhP33RZToe1dJzBPMixqxIoJovEUoRN/hg/jaHL6QR5/HcVMfIyNjM22WqY
 8U/SrBXcRDyB4lsmvIlXwt6ex+WnYjpn5gDP3XawZsRuRCLaRlZ5k46
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: YhaSIRpLw80GtJGAPTPLpANHTmGtUjna
X-Proofpoint-ORIG-GUID: YhaSIRpLw80GtJGAPTPLpANHTmGtUjna
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/JdEV+iEPGTH
 SjP9MlAfcoqQywzewINIbzUUzJ7gHdid00tvU5LXhler3Uxbh4Ap/USUF1D/V+p7ah3jfYecwgB
 lVAtiONpocyXLYkNmByvYchvZBV1JeSLOHKoEdoJd0oFENsthTMwGNLlImkilywj6O5pB8J0q8W
 wfDR/d0T2xCgIc3X4cYBHcBJz9znhlIIBIVRfVDnZpZAoNmq2dKfO5oS/m90zzQfNMbJ3HpA7g3
 Zb8OqV5uugUgZTDfpDqnqNNiZ0XElifoVYH9jt0HqX6HTd+8kjCOKUgzpBbB8Nyd/sBAUoi8a1o
 PMm5W4bbhrlDzI42oxuvEEkAv84VELDYQ9lsJ1+VG4c6PKLGfcjbkJaK1HtohUEfzyrghABCggC
 8q+PofVKB3BMuzExejO+Di3MATCCvK9b3T+wBiD3fTjrCoVH5S2OfPOfohuv7J+lMkIvR4HVzmG
 ut3qt92FkwpHK97QiMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXxxGSjzARHcgD
 bz7aoZGzQHJXUKMxCSiNllfaAbPaIxaUy2GkUiuv0FgXpjpycjryztAuwNAgtIVnlsYrTDxejaA
 iU3oV2ieve/ImbwVBvN4Lq9M4zMjHjg=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c36a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=_eeGUSGHzPgYkwSUgSAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to compute the divider needed
for a requested baud rate. To work around this, firmware instead
exposes the SE HW supported source clock frequencies as OPPs on the
perf domain device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Call geni_serial_set_rate() unconditionally from
qcom_geni_serial_set_termios(), and use geni_se_set_rate() instead of
dev_pm_opp_set_rate() so clock programming is handled centrally by
the GENI core, independent of the underlying clock-control mechanism.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..88b64db0ce06 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -113,7 +113,6 @@ struct qcom_geni_device_data {
 	bool console;
 	enum geni_se_xfer_mode mode;
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long baud);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -1461,7 +1460,10 @@ static int geni_serial_set_rate(struct geni_se *se, unsigned long baud)
 
 	uport->uartclk = clk_rate;
 	port->clk_rate = clk_rate;
-	dev_pm_opp_set_rate(uport->dev, clk_rate);
+	ret = geni_se_set_rate(&port->se, clk_rate);
+	if (ret)
+		return ret;
+
 	ser_clk_cfg = SER_CLK_EN;
 	ser_clk_cfg |= clk_div << CLK_DIV_SHFT;
 
@@ -1499,7 +1501,7 @@ static void qcom_geni_serial_set_termios(struct uart_port *uport,
 	/* baud rate */
 	baud = uart_get_baud_rate(uport, termios, old, 300, 8000000);
 
-	ret = port->dev_data->set_rate(&port->se, baud);
+	ret = geni_serial_set_rate(&port->se, baud);
 	if (ret)
 		return;
 
@@ -2059,15 +2061,19 @@ static void qcom_geni_serial_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
+	int ret;
 
-	return port->dev_data->power_off ?
-	       port->dev_data->power_off(&port->se) : 0;
+	ret = port->dev_data->power_off ?
+	      port->dev_data->power_off(&port->se) : 0;
+	if (ret)
+		return ret;
+
+	return geni_se_set_rate(&port->se, 0);
 }
 
 static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
-	struct uart_port *uport = &port->uport;
 	int ret;
 
 	if (port->dev_data->power_on) {
@@ -2076,8 +2082,8 @@ static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (port->se.has_opp && port->clk_rate)
-		return dev_pm_opp_set_rate(uport->dev, port->clk_rate);
+	if (port->clk_rate)
+		return geni_se_set_rate(&port->se, port->clk_rate);
 
 	return 0;
 }
@@ -2160,7 +2166,6 @@ static const struct qcom_geni_device_data qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2169,7 +2174,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 #endif
 
@@ -2177,7 +2181,6 @@ static const struct qcom_geni_device_data qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2186,7 +2189,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 
 static const struct dev_pm_ops qcom_geni_serial_pm_ops = {

-- 
2.34.1

