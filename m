Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190570;
	b=vQoE7cJvX+MXafGundz/gl6KjRhx8b+p8MRL/LHKO5mYTSsm1PMrDERTLIwjAtQCoEin
	 8TG+gZVLT3jXiMkdxMXf60sFPjTZTU8RCFTIzwbgzOTQvM53GTILzt4z9ilKUrveLhcZS
	 U5fepnlEbm40xo0u/3+vDXM4TzyAWsUMT7mHHfotngz0yAWxJw+JvqkoB0iRFgRjNu6vz
	 31FCcbtKzcwNPpNeLEzPnkcj+5+CRU5jcv5o74TKqpj1FKIAZDL4Mfvf1+2cUtIkakAA2
	 W4VqKYQGfkYoocDUu5fOTUM9opIA6vfoJQ6HQKM7hH7tPQBxN8WM2eyaCALDpu8H76g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190570;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F/4RyDh5YRBFm2cKb4rWlLl9O4JxWAGIJLhnuAPDXFE=;
	b=dDD7rUw51ClfpM2LcDi8/pQX/EWehj8yY1DlbxpyE5mKjqIuXwam21nvZxGmxbn9B7AT
	 hjnXwzbEp0cylJLOzMLaUMLRRy1hSsOsonaxGoeqDoP0mlki87fHMZOBsYXZDEqPL19OP
	 ZiH5rqCuapgT1Ykk/XAw4PAeGMc1Z3Az+dSSgIBazKTez/p/fs0Pc9P7imEuaBdJKeENW
	 B0W0uC6uLe/4n1hyD2YQ7F047UbdlkYJPGBL/w+1w184yJZyMqXzjX/Lc7LeDMmPio4as
	 9EW4Bh8YuagExqX8NscDfLEcKIDnAYjzf6ZEHCdMjMxsF4cmb4X+uJanOf+ngKT4VcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=QxstcyMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010031.outbound.protection.outlook.com [52.101.69.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762DF606A698;
	Fri, 25 Dec 2026 09:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762DF606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=QxstcyMz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kjV4XbDhLLeTgXk3ZSmyXBaXG4EGgfdIsV9XaJp3DCugrXUJmwByMYI//tQLAFT4+QXefge1nC3zVl8udqoDKbRUTDONe1ArP4lEarkWnKoftm0mPz74eU/XD/7s+zUugTRR/GQp0GWHnK7HnSoezPWC65KImCPKYDwoHP+tqq4TWUCihqgZc+DwEZfwVzKNc+i7GrHq+huuwSG7T0LfC2B5FlJTrWKngb0xLDFelNm2gzZvZb/qvX5nRR0qyBTxlQW266tVRzhvDyAJbtO3ywVREAg6X3/akL9zaOP+kpVYRxjd3jrMV3aaVUPOkGOoRjsjW/v1ZTJgBnqqKDdi+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/4RyDh5YRBFm2cKb4rWlLl9O4JxWAGIJLhnuAPDXFE=;
 b=XGjIWzaRdNLTnNTMUkVj7DqmhNDDoVZWW9HZtvhUOvRvTs0oZHbT1O/GC6MZyty//OYeA99sS6l6Gis0vrkmNMJTtWQvmjH8ZfaO+Wj/1KLDEXFbICZdYMCgWDWiiW3XF0KSCgOb0P3zNay5ZAdRtp55J0zJZmMw7LFBdbb1ziDes7gjkhZnNN61KrdMPzmPuKEn8mpRvLfP8DB9OX02at46qPUx740k80lVtNKkbWnQmP2Oy6HKLYOWgnvYCOB8hvj4FiW68D3fT8t5pbjHSXp0ti/dp7PEUzqgs3zpIMFhNuiLt+wHecRlA+U/qxGYWPnekC3PUTDvAuo4hrzjYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/4RyDh5YRBFm2cKb4rWlLl9O4JxWAGIJLhnuAPDXFE=;
 b=QxstcyMzKXvQ2avmlUBrGVergakNKsBRNb38oXsV/6kUqAbeCFb3uX4d1t7u8ZhgaE5Wx0PPXk/27LbSYjXCdtDg4j4JOE9VqR0wRTLmOcsI31RSLZ5nunOnd9BJPpz2Ohwg1pHFsbXyZ27hWspAw02upRrU5YW9Nqk33k07Ltk=
Received: from PA7P264CA0025.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::12)
 by VI0PR06MB9390.eurprd06.prod.outlook.com (2603:10a6:800:24b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 09:22:46 +0000
Received: from ZR1PEPF0000E462.eurprd04.prod.outlook.com
 (2603:10a6:102:2df:cafe::31) by PA7P264CA0025.outlook.office365.com
 (2603:10a6:102:2df::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 09:22:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 ZR1PEPF0000E462.mail.protection.outlook.com (10.167.241.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 09:22:44 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Fri, 25 Dec 2026 10:22:39 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: sashiko-bot@kernel.org
Cc: devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 2/4] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Fri, 25 Dec 2026 09:22:39 +0000
Message-ID: <20261225092239.1647163-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-285658@kernel.org>
References: <20261223063303.990787-3-johannes.schneider@leica-geosystems.com> <sashiko-outbox-285658@kernel.org>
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
X-OriginalArrivalTime: 25 Dec 2026 09:22:39.0927 (UTC) FILETIME=[7CDF8C70:01DD9451]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E462:EE_|VI0PR06MB9390:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 76715ae1-12bd-424f-6b1d-08df6268a20f
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|261223233116899003|36860700016|56012099006|11063799006|4143699003|18002099003|22082099003|261026121527099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	bWe6ICXFO3oDB9OqUy7prL8GY0UKhKuhFdE2eR6w+NC4esmkhLnOLSgV0Q9cBoI572a/dZ7QsNd2bAhUfD5U9QquRREmHM9EKelt0L0Q0nyC3KlWlwoGUFVMzafjPjW9+QqMGFEEg0i5dccrAxDwchUBns3H7MEJrzRypAQ5oTHOffIbv9Qr3fMwx1RetavkQAfvnW3R591XqOTVWGf/cBpEUZV6xWonuR/3piwUcmJL+6jWguTMpBDwZ0dNjTcNN0l52JCYWmVxu6YMBw5isglyja9L0Yf1H8U7XYh557DXLvu7zc9H3t02zr7bpZqZbHal8/fMalXhKbt7UtprcefgCkA+paqfuWmfwIzpt12bVcK3oBVFCh85UznIoaHjQ0n6Eb1DudcD5Q9aGhbnLP62v5NTHsMujzx/1LWRr9QqZS9JH1Wr9vbBNjA5LBp6NI0b1n7Dipzqxs2TpG1pmR6kPNDvJ2tPR0iilCxTF8YwvGEp5uDvlc8IuW5Z0JQwC5EKVw4i5ywJ/GUS3CvfPTNZvWuYqQuvoEcbOY5siC6wNkpPtuCwimoxtc+GqpbdGIPg/fDp2Qgn+Qvd/RIZkbg2HzSko00rypT8E1GcoRAVokz5nRb3rLIvwclWSC6LKV1FRaHHBbiIN+lT6An4ChPgLI47IrYRKRFkCS91wTHx8I0fc87SjCHfJdtexYpBCgplvMURjB3xvzmD8XXcuw==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(261223233116899003)(36860700016)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3xvkpejfdM0sm7+m4iii3LZOJQW4279Svlo6irtuTioeXMBf7/Hi8mOJm782Vjnc7vqAXpcNFMp6+ei5SqQDsQIYTc3rasB06NCKozUYquZhSDh9H0GoMIDHt2BkX2s3GX8xNzWDVBBjrMqGUpCMuAlfS8E6NlYE/j7dpjM9HZpuOKBW3kb0MpO9AAkwNSerHKRRUYRG8mXMemwr/BFKxoXzJobjrVWjimMfngtJzixvJSkvOpazrxO1LjaxWonELpru8jt8NP4PrbgKvLlMASWXDjIchF8lkDokirPNTKUxX/gtjr9zBoeki/mOmwADM0v/fFaKZPu6hB3JCxT3k7+ARh6XXJdsomw6YoZwQNwkUWsAWWW6ARiodXfsB4jRTBFz7/ACfgKBfo/Q1oUxbo63o4VOJ1fgD0CQ1Fs3Zie1dDSEliuouVg3roBJSu0o
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:22:44.4354
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76715ae1-12bd-424f-6b1d-08df6268a20f
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E462.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9390

On Wed, Dec 23, 2026 at 06:44:07AM +0000, sashiko-bot@kernel.org wrote:
> Should this binding also allow the optional wakeup-gpios property?
>
> The SC18IM704 has a dedicated wake-up input pin to exit power-down mode.

It has none: the RX pin is the wake-up input. The datasheet lists pin
10 as "RS-232 receive input/Wake up", and the bridge leaves Deep
Power-down when RX is driven low, that is, on the next character from
the host. There is no separate pin to describe, so the binding stays
without wakeup-gpios.

Johannes
