Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798756834;
	b=UWquIkrU5KQhGI080BpfcDwMhu3LNmt72n07RMUcykqRb9UxFhboCEasE/06oGeuR/v+
	 xNjK1mhsBKOr8DejPrN1UAL4Rvkc7kbVm7B6M97471sHpddR3GNbFsi+LvltrMEPq4/MA
	 J8J4PYr7zA47lqhIJCQ5yq2ER6P58mgM7YJ/UupHG/b4tReZJNd/2waDpETABRjxaFBhj
	 y7aDh3GQwF2c9ciWzAQ0gZy8i4WSv7QO/oG6RP8daYttfldk7H+tJdjntieC8e2tq0rm2
	 kRzgYLylhmW1cTmKPc3PuppFZ+7Ypk5PaO5L7qpe0t+R3psN01h11cT4zBubqy3i7dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ASRs+hel/pt9UGAEULCQpy4k8UaEB5Zf2j9WxUNvMak=;
	b=GY0v0VyJGYJSVATMtKcAjJmL0Ws/xXMbsw+8xjjj5Qcs8gNF114FKlnUy7+V5GlVsGZd
	 GuMa7i1ZEBP1qbiDd7Lt5/+Bgr0mR1qRGO54tzmI5V1qlpJ8WYUm1piX6zE+G8aAvyNP4
	 rTzEvCd0ieu58BFgipZfuYqwqRd/j5WM2lzvZbEfL2KM/ur1wuBApKO1fAaofUL/89f5R
	 36QWHjKBrUeZh6gDY5HhtuYoSZ/dy8TyrxugIJDlIG51Fzt8al6qVHz+blgPBh1WDINm7
	 DzhCmn5ObgDpFqUmtlnILuhCg7gD4rEbdXEJZSKXheVzYq0/XyHkblStZTu1roiW+Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cJtUjuag;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fRHJzXTp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8822B606A31F;
	Thu, 31 Dec 2026 22:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8822B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cJtUjuag;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fRHJzXTp
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BVCIDBm1974062;
	Thu, 31 Dec 2026 16:40:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ASRs+hel/pt9U
	GAEULCQpy4k8UaEB5Zf2j9WxUNvMak=; b=cJtUjuagSQocEPhvVtiaTaXqjIS7z
	K9AqZAKJWR2ZeteQx8Te/Z4r4aS3mlYKhtPuZM2EvRk9zvCg4hvt50srL5Ue+NqL
	+YeKqAVA9taAAFy8RZSXO9xmrgPZa6zRdKDeP4rg/dWCQWs8PU6ury37bzbsDWsF
	08QVCiwNr4wQ7VEZGSq6Pt3fBE7OOp9mCVWpgoYWpvGVWiI1iVF6pXev35TI0lqO
	M9IB35zW+3Wr4M71AWTnfCmj4qb9RVICm9kyaakrd9O0JakIBR8TAlN5U2tMidBM
	OZvQsUqjFS10/RikveUG3fl402oujJQiHJEuevY/i9gmSDjjMCKBzHJYg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013039.outbound.protection.outlook.com [40.93.201.39])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jwpx8t7x7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 31 Dec 2026 16:40:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rnek8rfASAIWcXyB671CEe+4ky0ENJSGTf5qxw0udiIF6dWOH/ruGkzupVAHcQwtzhR0ZZdlkxFjZFP6M5aqKbwb0ZdPOPW3dpRrYRxcBEpFJC6pTocmmJNLgoxk+hNhzQkex75X5lPAcVSwQ52qTG0j0xOZVKM62yAQrazNtL3HvfSVX3YW4peMtBA5GxVsOOa4YHIZYDn7uAi1+QG5KlMcqF4SVueOCeIb0WU2t4ziVWJX1I3FRjHdEsqhi3UqmLh+wni522fpyp2FBH6m88Tk8LLoMSqGt6icS+oM5hwLEVUXDc1GjrZn4FH4FzcDFxAmir4yio9hw7mc3ofH2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ASRs+hel/pt9UGAEULCQpy4k8UaEB5Zf2j9WxUNvMak=;
 b=w6TcclM8mskmyFWb8M7e9wohvxqu+ZdTVTRG7aCmsVQaIRsL3VQyV9OKpaQ8TP8nDBn8aGrk/oAwia5wTxj3zUE2ZD1hMCTJPT6cao5m5r6o8xJEoudX9mS1j4sVIsmFlwrHAZtqMU7DI7Q4qjXnL9bucuAJXKSzS350Popqvac1K5MqWoa+A6yCVIeeUbUq/hxK45hXoq1moI+zlqYXPeih02pEh6g0rYYHUgKO6DtxVDe5JwVPOv+4S60jAsgLtcbon61eHXTvSHX2ZllrxoyyQLXR8ZEApdjsgc1jcpnbTMC+cwZkC9Gu6hvlTe3tvGmIeJuBc5dT/VSx55nqGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ASRs+hel/pt9UGAEULCQpy4k8UaEB5Zf2j9WxUNvMak=;
 b=fRHJzXTpsB+IPEZTLEa+hi7WnXeq0SRej1eRjL05NfD8LZgSlQ9zOhXv4YOD7fZ33pE9DPw8FenCLZ9uQ/bN4iUzJq+DYMCzREV/YDxH0l4tYuRcBkcsJFEj9fHbFGSQzEURxnd3j/yrooX89FjoVvNZDoWT3G4Jy4lZQvaa/1Q=
Received: from BN0PR02CA0024.namprd02.prod.outlook.com (2603:10b6:408:e4::29)
 by EAYPR10MB997828.namprd10.prod.outlook.com (2603:10b6:303:2c1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 22:40:13 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:e4:cafe::7a) by BN0PR02CA0024.outlook.office365.com
 (2603:10b6:408:e4::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 22:40:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 22:40:11 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 16:39:43 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 16:39:43 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 31 Dec 2026 16:39:43 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BVMdhO41068569;
	Thu, 31 Dec 2026 16:39:43 -0600
From: Sen Wang <sen@ti.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby
	<jirislaby@kernel.org>
CC: Sen Wang <sen@ti.com>, Tony Lindgren <tony.lindgren@linux.intel.com>,
        "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
        <linux-serial@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <stable@vger.kernel.org>
Subject: [PATCH] serial: core: Resume the port before taking the port lock
Date: Thu, 31 Dec 2026 16:39:23 -0600
Message-ID: <20261231223927.3577062-1-sen@ti.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|EAYPR10MB997828:EE_
X-MS-Office365-Filtering-Correlation-Id: be0a7973-7008-42a8-4065-08df678f079b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|261223233116899003|82310400026|18002099003|261026140227099003|10067099003|261022075727099003|261022115727099003|261021130227099003|261021135927099003|261021133027099003|261021121427099003|261009221227099003|261021123027099003|261022113327099003|261026130827099003|261022105027099003|261102123227099003|261009223027099003|261026135527099003|261026121527099003|261028144727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	95otT5iWkl8ld/+304XoFwW0yFjI6lMXSe/ZR5xEeBHWSV06kQuDSwpHBjr+28T1A3/dL/Uw/lL6TOecI5gvEJFyFcKOA1rvBJQl9Rm9avz6fojeCVM943qwlWo69s57GB49GVhBaVQPqfGLk/Uf7yvIgK79o5HgFg2/EJGD//o83BYo8jkrq82TXZrcUncL7l8uJX/bxUcC8Ko1266vQn7J6frTC+fIkhM8HqUWuEibU+Fbswpmw3v0O07ShFj5N4DOH42r3eWyP8NrH//YqoPjuyVRib3KCC+3l2jDsY/utXWZ7kq97FHg4Dv8qjVrXPobiCKM2l1vk4HrQbKUQsAn2tTnjvL3U0/szsqjTDP4x7KE8LO8+5XJuqYRPifDOM1ZXkwjJXcXJbnBse/EfDeXOyrA5J0vpeXtbjkJJxFVqGd0JlweLj/8mNBf3sws3CRdhhHzZ3Xq93nQiTVEVDrB98n2q55C0a40Hxy77AcvHjIZalR6Gpd93eutDog/Ba8ASnMAjGT5JT8IE1GOQO5c6aq8KL1oaFbdtmvvEphrensBJhyNVD4hqMpD64gbpP01M6VOl1t2jvrRZKctOXh7C+wB1/4RqkB2t/WcF64jvYDkgnrs00kaMpCdOE7WDCsuWXrgvqaFsf81XXg1OIiR8yDGSIHmPsfawYXuifI=
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(261223233116899003)(82310400026)(18002099003)(261026140227099003)(10067099003)(261022075727099003)(261022115727099003)(261021130227099003)(261021135927099003)(261021133027099003)(261021121427099003)(261009221227099003)(261021123027099003)(261022113327099003)(261026130827099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026135527099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yHP3YlkhKVWNSVQAJXarzRWn/phJ7iP4W5/TFvzoL2KLTqsinPC84UKpMzrJM+UwZWRTdDz7QuLk8PRGCXrtGXwi/hBa7XTsqu5YsoSmn3+KupQnhYPeSe1uTXGy18+LpkzpcTzaDzr/ioKjwHT9ylcr7zQbS8DcipDR2VmTXIP0qxrvGwGSvpBip1opnG8a5K+UyETTiHtX1aGREmKfDg4uIuQbnlYongHZrWE+DWKVk0ojDFtPMhIhfbLtFjCRxOOmJ0OYQka8uyvPGd0q2PnAjB3IAMkrKc6aYqv1qLkX3c3x+qeJ6O5ZjOczifrCZqOiplL2UXmK0MybyrraxUhWTDIyfkyiNFBWsppW696FHPaGFVKlqAuCHMpxP5BPKyC2UHve0UMqiN7PdAed1B1DiROwS47T5i8w4gi+ohqJbVpaBGkd/AaCQZbXVxOQ
X-Exchange-RoutingPolicyChecked:
	I+XpRqjuCsIpoKDbC/T/RjN4CpmoXaaelDJopoDkPoU5hZ8Fasggyi1ZR9brZC7Vr+09qhENcqM8Jefp0zoYFEqFUHfIdcjOQnrYh8LBASIIBlS22XlJEeTcyugevWcqy3+/+8qfZNHvdscal3+3mfCZzeQpV9yl5UG5JwHhHQ/FyXs8p4oGu3qDlz5y9iL2wmR6k6nUJy4zAiigIBjYcGYIk9Hjssn2N0SXf1yCYPnWRct+vrZsmDl+Ufrzao8BQwPtpXGB/LmNhKIJH6Hgi158NZ5/00TMFr5xNlhPMC7or9NhoA2Nq8eLcGZMFBkb43upKMx7oJ+SkTk8ipCTyQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 22:40:11.4370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be0a7973-7008-42a8-4065-08df678f079b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR10MB997828
X-Proofpoint-GUID: 9OTddxpQIJge0rK9BWw3Xoe1yzI_Je04
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA5MCBTYWx0ZWRfX5Fwn25tg2zSz
 qn9tcUeG5AOCk7jyz4hef+S+5qrGmOdtmpuAHaHOWKrsW2X9iVjYB5dppDwq750ePOmc1DUkdEo
 CYuDPdQ4+1/DPNO81YX6H2Wt19rRFrvr2gGdQyhjZLqc/L4aKm6lYCQRZqBsNUo3b0nuUkRfnoC
 TQt7veXHg4SZa5+lL19MgaLIbg0KUq5N4BtJdUYaF2eGR3kTHSH8fLTjOilZzVaz0V1eMYkHsOt
 t5AzHEEU28bIKa2M8TO93Q6Pw1QVQZ+u/kqe5vmahWh93Y0rObf1bStKrn6n9+23s6y1FDEdyxR
 rmajQJDVb+ehIq1fcDlfcqvZ98HQTNMgVtjtGaHd78zLZbzvmBHFB8HW/s3XhGcXkI6azH7vJBS
 d/QWRHEf9LyNumlV22Jxw2NPI9Io0h3NOs+Kkmor+5yfe0Th4AWi2QP5rWggFCkNVKEW/fj8k9G
 GGRH3Pck3QDja7rTl4w==
X-Proofpoint-ORIG-GUID: 9OTddxpQIJge0rK9BWw3Xoe1yzI_Je04
X-Authority-Analysis: v=2.4 cv=McP5KJ/f c=1 sm=1 tr=0 ts=6b36d9d1 cx=c_pps
 a=OPuTCcLOD/60NKbq+Taa8g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=sozttTNsAAAA:8 a=OxvGx8BZnMRu8m873nsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA5MCBTYWx0ZWRfXwLzYXNjNEbtp
 YO8l4lNwDy5zzKdnAr2hc6nEUFSXLYjJEzLCj8VreW17P1IMsQg7wG86yBtXGrKWfXgeTCve6hs
 MnAqP5ZDbZaJa/jcfNynruNBu05snbQ=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12012
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1011 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310090

The serial core calls port ops such as get_mctrl() with the port lock held,
but doesn't make sure that the port is runtime active. A driver can't
resume the port in these ops, since that can sleep or need the port lock.

On a BeagleY-AI with Bluetooth on an 8250_omap port, reading
/proc/tty/driver/serial while that port is suspended hangs the board:

  BUG: scheduling while atomic: cat/6987/0x00000002
  Call trace:
   rpm_resume+0x190/0x668
   __pm_runtime_resume+0x58/0xa8
   serial8250_do_get_mctrl+0x48/0x100
   serial8250_get_mctrl+0x30/0x48
   uart_proc_show+0x144/0x4f0

After a bit of digging, this turns out to be a known issue discussed in
[1], where Tony also suggested the change to be in the serial core instead.

Furthermore, other similar ops paths have the same problem, replicable in a
similar setup when:
  - a serdev driver opens the port
  - with autosuspend enabled by userspace, and modem control, termios, line
    discipline and RS485 changes, TIOCMIWAIT, close and system suspend

They all call get/set_mctrl(), stop_tx/rx() or a similar op with
the port lock held, and most of those paths don't hang the board, but do
trigger a BUG as below:

  BUG: sleeping function called from invalid context at drivers/base/power/runtime.c:1190

Therefore, resume the port before the lock is taken, and use guard() where
it holds until the end of the scope. uart_wait_modem_status() uses explicit
calls, since it sleeps until a modem line change.

Fixes: 8b45503776b6 ("serial: 8250: lock port for omap8250_restore_regs()")
Fixes: 8700a7ea5519 ("serial: 8250_omap: Drop pm_runtime_irq_safe()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/alSv8BPCOiyKvOI2@tlindgre-MOBL1 [1]
Suggested-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/tty/serial/serial_core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 0b588273f..c706ff83b 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -184,6 +184,7 @@ uart_update_mctrl(struct uart_port *port, unsigned int set, unsigned int clear)
 {
 	unsigned int old;
 
+	guard(pm_runtime_active_auto)(port->dev);
 	guard(uart_port_lock_irqsave)(port);
 	old = port->mctrl;
 	port->mctrl = (old & ~clear) | set;
@@ -223,6 +224,7 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	/*
 	 * Set modem status enables based on termios cflag
 	 */
+	guard(pm_runtime_active_auto)(uport->dev);
 	guard(uart_port_lock_irq)(uport);
 	if (termios->c_cflag & CRTSCTS)
 		uport->status |= UPSTAT_CTS_ENABLE;
@@ -1120,6 +1122,7 @@ static int uart_tiocmget(struct tty_struct *tty)
 	    state->pm_state != UART_PM_STATE_ON)
 		return -EIO;
 
+	guard(pm_runtime_active_auto)(uport->dev);
 	guard(uart_port_lock_irq)(uport);
 
 	return uport->mctrl | uport->ops->get_mctrl(uport);
@@ -1255,10 +1258,12 @@ static int uart_wait_modem_status(struct tty_struct *tty, struct uart_state *sta
 		goto out_deref;
 	}
 
+	pm_runtime_get_sync(uport->dev);
 	uart_port_lock_irq(uport);
 	memcpy(&cprev, &uport->icount, sizeof(struct uart_icount));
 	uart_enable_ms(uport);
 	uart_port_unlock_irq(uport);
+	pm_runtime_put_autosuspend(uport->dev);
 
 	mutex_unlock(&port->mutex);
 
@@ -1521,6 +1526,7 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	uart_set_rs485_termination(port, &rs485);
 	uart_set_rs485_rx_during_tx(port, &rs485);
 
+	guard(pm_runtime_active_auto)(port->dev);
 	scoped_guard(uart_port_lock_irqsave, port) {
 		ret = port->rs485_config(port, &tty->termios, &rs485);
 		if (!ret) {
@@ -1680,6 +1686,7 @@ static void uart_set_ldisc(struct tty_struct *tty)
 	if (!uport || tty_io_error(tty))
 		return;
 
+	guard(pm_runtime_active_auto)(uport->dev);
 	if (uport->ops->set_ldisc)
 		uport->ops->set_ldisc(uport, &tty->termios);
 }
@@ -1777,6 +1784,7 @@ static void uart_tty_port_shutdown(struct tty_port *port)
 	if (WARN(!uport, "detached port still initialized!\n"))
 		return;
 
+	guard(pm_runtime_active_auto)(uport->dev);
 	scoped_guard(uart_port_lock_irq, uport)
 		uport->ops->stop_rx(uport);
 
@@ -2078,6 +2086,7 @@ static void uart_line_info(struct seq_file *m, struct uart_state *state)
 		pm_state = state->pm_state;
 		if (pm_state != UART_PM_STATE_ON)
 			uart_change_pm(state, UART_PM_STATE_ON);
+		guard(pm_runtime_active_auto)(uport->dev);
 		scoped_guard(uart_port_lock_irq, uport)
 			status = uport->ops->get_mctrl(uport);
 		if (pm_state != UART_PM_STATE_ON)
@@ -2422,6 +2431,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		tty_port_set_suspended(port, true);
 		tty_port_set_initialized(port, false);
 
+		guard(pm_runtime_active_auto)(uport->dev);
 		scoped_guard(uart_port_lock_irq, uport) {
 			ops->stop_tx(uport);
 			if (!(uport->rs485.flags & SER_RS485_ENABLED))

base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.56.1

