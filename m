Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272006;
	b=FdFiOLNrqRgMVim8UqO4FCFnTn+6J4BLOxfLJuJ0hGgllB6KD0+LZhO3c3bcYK+gv4oH
	 fAUgIYFAVsdnSVgYi/D6oWkwTS9QMSQPDcENN6jyKOBHqi2gqfVtTeL7jNjkVxEItzKJa
	 HXTPMXqrnfvXyYGkL4dgNwaQ5sBSoUvGf/Wk0NvD9dpc5+GmH8Py3Bi2RK5QSQFlQmG0C
	 /QWYTIBZkf9WIX+b/2Da5yRFSuX1BkV8ZmaoTRaQxbnGmTYE0cCG5aabzC06gV3SQw0cO
	 K9Slky816GPoLGpzpDDjB62Gbj/WloISRe/zjVJx30RN9McEA77GnCkK0TLUg3t1y+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272006;
	h=DMARC-Filter:DKIM-Signature:EX-QQ-RecipientCnt:X-QQ-GoodBg:X-QQ-SSF:
	 X-QQ-FEAT:X-QQ-BUSINESS-ORIGIN:X-QQ-Originating-IP:X-Originating-IP:
	 X-QQ-STYLE:X-QQ-mid:From:To:Cc:Subject:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Date:X-Priority:Message-ID:X-QQ-MIME:
	 X-Mailer:X-QQ-Mailer:References:In-Reply-To:X-QQ-ReplyHash:
	 X-BIZMAIL-ID:X-Address-Ticket:X-QQ-SENDSIZE:Received:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=TSZTuEOBR024dZ122hqp9nevcL9zjzgr8nPExHRAGSc=;
	b=AKtzhh7+jKwDz2vagixePkwepHNRc3q7FEGivXCfEkd5p6KKTOuc8MoTZv0a230b+Knq
	 cfPP7O9OiTekV5Y0MTTlAMzsPcWFXWHOrlA3vAiZoYaMmoXnk8078Hoj5CxVQYCUFVpm/
	 AQ6te5JJn+7h3KRH/cfDgjNN61ueac3zcMiy4HpCtZZhE4bJsK7iU5DjdLou1BA2r4vMa
	 mlJtH/ZRjtCmQZ9shW1l3CC+bDUAduGB7ARq+f6409e+z8ayV9jCktpgev4TWlxdBTG00
	 WajiZBSH7b69XKKvMszy+Rtm8dG1rEvm7Wd/plFwIJxLKodmbNcAkAoBOp9eV909R/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=nJNunwIs;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4731E606A322;
	Thu,  3 Dec 2026 04:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4731E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=nJNunwIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796271939;
	bh=TSZTuEOBR024dZ122hqp9nevcL9zjzgr8nPExHRAGSc=;
	h=From:To:Subject:Mime-Version:Date:Message-ID;
	b=nJNunwIsBGQR38ssllnM7MTYpnnVRmgNjsHH0qX/7rLWYklzakZC4pE4CfkxYLrDb
	 Mu65J1nP+v0sR7LLLQG2CowB1WBSOGjpJxm1qS+PCErleaBAhNRQuTUwTPzn7hymFz
	 4PFx12P/4webUe7oWCQPqrwL6h31JEYxtAFVw7Cs=
EX-QQ-RecipientCnt: 8
X-QQ-GoodBg: 1
X-QQ-SSF: 00400000000000F0
X-QQ-FEAT: D4aqtcRDiqSlXlpbK7AkXTDcolCrkFqn3C7Hjr8FHuU=
X-QQ-BUSINESS-ORIGIN: 2
X-QQ-Originating-IP: iXApKqJL0auztL2QxqZiFR8dcur+UkDjUR+MJp5m+0Y=
X-QQ-STYLE: 
X-QQ-mid: lv3gz7b-6t1796271937tfac82417
From: "=?utf-8?B?5YWz5paH5rab?=" <guanwentao@uniontech.com>
To: "=?utf-8?B?SmlheWkgWmhhbmc=?=" <zhangjiayi1014@gmail.com>, "=?utf-8?B?R3JlZyBLSA==?=" <gregkh@linuxfoundation.org>, "=?utf-8?B?SmlyaSBTbGFieQ==?=" <jirislaby@kernel.org>
Cc: "=?utf-8?B?Sm9zaHVhIFJvZ2Vycw==?=" <linux@joshua.hu>, "=?utf-8?B?bGludXgtc2VyaWFs?=" <linux-serial@vger.kernel.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?c3l6Ym90KzA5OGNlZmMwOTExYzY4ZGI1ZGFi?=" <syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com>, "=?utf-8?B?c3l6a2FsbGVyLWJ1Z3M=?=" <syzkaller-bugs@googlegroups.com>
Subject: Re:[PATCH 2/2] vt: let the console port hold a reference to its tty
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Thu, 3 Dec 2026 12:25:37 +0800
X-Priority: 3
Message-ID: <tencent_3AE33D3111D129544DDAD431@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
	<20261202180556.4149260-2-zhangjiayi1014@gmail.com>
In-Reply-To: <20261202180556.4149260-2-zhangjiayi1014@gmail.com>
X-QQ-ReplyHash: 3791024274
X-BIZMAIL-ID: 12350657445216867277
X-Address-Ticket:version=;type=;ticket_id=;id_list=;display_name=;session_id=;
X-QQ-SENDSIZE: 520
Received: from qq.com (unknown [127.0.0.1])
	by smtp.qq.com (ESMTP) with SMTP
	id ; Thu, 03 Dec 2026 12:25:38 +0800 (CST)
Feedback-ID: lv:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: M5znx2hx04lb7Wf0oiB03ktSK7dWZb6jhqQDx7AcvxNyEhUhi+wZjoad
	WaRhzCkchammwLz/3vGdwYtCV7Vu689WZzsre/lkleFqA8C+ozkeBae52yJk9YcZ7PeiuH8
	zyv4h7kckxy6gpaFurlh3R1cyDRfPBeb6j8OwMZy1WDe2DhQV4BT7EPQVt/NYiyl+Rb4Mis
	Z6ckHGGXyNdOsMpzj7cmIPry/+dB5cvSfauH6tCZwRAasIk5DjU75cH6II8x29qsfukDI+V
	IMVYhrk4VfPZQa7ya1DpKAMwsAzpBeiWGxQI+xGw4ZdD92LI9NIfiufN8JQJKpFj8VOmqCO
	FIXAcn6txRmF8RTVsqojhViWYHMo6AZPyFRiigye4exO5rY+D5ZDtvELUPlt8j3UiApJ8V1
	L9jVES7LtHouSWppmO1xIoESqxxvEFiWPWzqU4amRbGZEeXdPcY4FXENfsbeo5X70cbbE74
	b9fr1RZsTVDXdCqRjsSkEpTapXlGh7rk+LYVdaC6wSB3bPepP+Xhdc0iwy43KHu8rr/f+PC
	0eVPDy3qJ0e3jUc2S5guBH8jNSxUr0IlEMvYNidKlVnO36jo3ieu82z8Trd4W2abrklvJwV
	JdqlXLYlQTjj3bSHaWI5FLmNpRSj7vXHe/fleUalAAYaiTrm2Ypd/Rk08YtoUqTAbxVCOiG
	sXHQWYIWv53SG0slEXorO8QlqyIcdqzzvz+K/CYbc7tAADKBe2Ts+MROfl2KkBK7dmHhbba
	gSkCw+0azksQaexHjOu2UFWdnqEYU+dNR2xO79h1V4vKgeRneje6cl4Q/y+eGvRYviuaU/f
	nno9B0KwRsmuKuHejrruo6oiuMNKiQYT2KWHdv9J4lhybHWEFS+atqV6VmFGvPlj97AEm+z
	MKHReKO+GkncJfU8ptQez2Widr0zh3rSsOQV0Ir44s5XqYoS7LFLiiDaax8qXbvoE+4h0Qk
	mou90Qg9ePoXcVb4kJ1qmpkRZoPf9/wG8YidgYCqq1ySiwjwQNYoCSf3mGVozHffkDrDA3o
	L8fGRG4YLQJE+nhRdH656E60gkvBGnrjf1thqLsEUnfWea43zA1t+GX1KWaAiBrMLKhJ44/
	5IeZxeRaMLw
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

PiBUaGUga2V5Ym9hcmQgaGFuZGxlciBydW5zIGluIGF0b21pYyBjb250ZXh0IGFuZCBjYW5u
b3QgdGFrZSB0aGUgY29uc29sZQ0KPiBsb2NrLCBzbyBrYmRfa2V5Y29kZSgpIGFuZCBmbl9o
b2xkKCkgZ2V0IHRoZSB0dHkgb2YgdGhlIGNvbnNvbGUgd2l0aA0KPiB0dHlfcG9ydF90dHlf
Z2V0KCksIHdoaWNoIHJlYWRzIHZjLT5wb3J0LnR0eSBhbmQgdGFrZXMgYSByZWZlcmVuY2Ug
dW5kZXINCj4gdmMtPnBvcnQubG9jay4gY29uX2luc3RhbGwoKSBhbmQgY29uX3NodXRkb3du
KCkgc2V0IGFuZCBjbGVhcg0KPiB2Yy0+cG9ydC50dHkgZGlyZWN0bHksIHVuZGVyIHRoZSBj
b25zb2xlIGxvY2sgb25seSwgYW5kIHRoZSBwb3J0IGhvbGRzDQo+IG5vIHJlZmVyZW5jZSB0
byB0aGUgdHR5LiBBIHJlYWRlciBjYW4gdGhlcmVmb3JlIHJlYWQgdGhlIHBvaW50ZXIgYmVm
b3JlDQo+IGNvbl9zaHV0ZG93bigpIGNsZWFycyBpdCBhbmQgdGFrZSBpdHMgcmVmZXJlbmNl
IG9ubHkgYWZ0ZXINCj4gcmVsZWFzZV90dHkoKSBoYXMgZHJvcHBlZCB0aGUgbGFzdCBvbmUg
YW5kIHRoZSB0dHkgaGFzIGJlZW4gZnJlZWQuDQo+IGtiZF9rZXljb2RlKCkgaGFzIGhhZCB0
aGlzIHdpbmRvdyBzaW5jZSBjb21taXQgZTI1ZDQ3YTUyNjkzICgidnQ6DQo+IHN0YWJpbGl6
ZSB0dHkgcmVmZXJlbmNlIGluIGtiZF9rZXljb2RlIHdpdGggdHR5X3BvcnRfdHR5X2dldCIp
IG1hZGUgaXQNCj4gdXNlIHR0eV9wb3J0X3R0eV9nZXQoKS4gV2l0aCBvbmx5IHRoZSBwcmV2
aW91cyBwYXRjaCBhcHBsaWVkLCB0aGUNCj4gc3l6Ym90IHJlcHJvZHVjZXIgdHJpZ2dlcnMg
aXQgaW4gZm5faG9sZCgpOg0KPiANCj4gICBCVUc6IEtBU0FOOiBzbGFiLXVzZS1hZnRlci1m
cmVlIGluIHR0eV9wb3J0X3R0eV9nZXQrMHg2NC8weGYwDQo+ICAgV3JpdGUgb2Ygc2l6ZSA0
IGF0IGFkZHIgZmYxMTAwMDAzMDUyOTAwMCBieSB0YXNrIHN5ei1leGVjdXRvcjY4OC81NTM2
DQo+ICAgLi4uDQo+ICAgIHR0eV9wb3J0X3R0eV9nZXQrMHg2NC8weGYwIGRyaXZlcnMvdHR5
L3R0eV9wb3J0LmM6MzIzDQo+ICAgIGZuX2hvbGQgZHJpdmVycy90dHkvdnQva2V5Ym9hcmQu
Yzo1MTcgW2lubGluZV0NCj4gICAgZm5faG9sZCsweDM3LzB4YzAgZHJpdmVycy90dHkvdnQv
a2V5Ym9hcmQuYzo1MTANCj4gICAga19zcGVjKzB4ZjAvMHgxNTAgZHJpdmVycy90dHkvdnQv
a2V5Ym9hcmQuYzo2NTQNCj4gICAga2JkX2tleWNvZGUgZHJpdmVycy90dHkvdnQva2V5Ym9h
cmQuYzoxNTgwIFtpbmxpbmVdDQo+ICAgIGtiZF9ldmVudCsweGUwYy8weDFhNjAgZHJpdmVy
cy90dHkvdnQva2V5Ym9hcmQuYzoxNTk4DQo+ICAgIC4uLg0KPiAgICB1aW5wdXRfd3JpdGUr
MHhiMjYvMHhmZjAgZHJpdmVycy9pbnB1dC9taXNjL3VpbnB1dC5jOjY4Mg0KPiANCj4gICBG
cmVlZCBieSB0YXNrIDEyNzA6DQo+ICAgIGtmcmVlKzB4MmI5LzB4NTgwIG1tL3NsdWIuYzo2
ODAxDQo+ICAgIHByb2Nlc3Nfb25lX3dvcmsrMHhhYmYvMHgxZTAwIGtlcm5lbC93b3JrcXVl
dWUuYzozMzk2DQo+IA0KPiAgIExhc3QgcG90ZW50aWFsbHkgcmVsYXRlZCB3b3JrIGNyZWF0
aW9uOg0KPiAgICByZWxlYXNlX3R0eSsweDRjZS8weDVjMCBkcml2ZXJzL3R0eS90dHlfaW8u
YzoxNTY2DQo+ICAgIHR0eV9yZWxlYXNlX3N0cnVjdCsweGI3LzB4ZTAgZHJpdmVycy90dHkv
dHR5X2lvLmM6MTY2NQ0KPiAgICB0dHlfcmVsZWFzZSsweGUzYi8weDE0ODAgZHJpdmVycy90
dHkvdHR5X2lvLmM6MTgyNQ0KPiANCj4gVXNlIHR0eV9wb3J0X3R0eV9zZXQoKSBpbiBjb25f
aW5zdGFsbCgpIGFuZCBjb25fc2h1dGRvd24oKSwgYXMNCj4gdHR5X3BvcnRfb3BlbigpIGRv
ZXMgZm9yIG90aGVyIGRyaXZlcnMuIHZjLT5wb3J0LnR0eSBpcyB0aGVuIHNldCBhbmQNCj4g
Y2xlYXJlZCB1bmRlciB2Yy0+cG9ydC5sb2NrLCBhbmQgdGhlIHBvcnQgaG9sZHMgYSByZWZl
cmVuY2UgdG8gdGhlIHR0eQ0KPiBmcm9tIGluc3RhbGwgdG8gc2h1dGRvd24uIEEgcmVhZGVy
IHRoYXQgZmluZHMgdGhlIHR0eSBpbiB2Yy0+cG9ydC50dHkNCj4gdGFrZXMgaXRzIHJlZmVy
ZW5jZSB3aGlsZSB0aGUgcG9ydCdzIHJlZmVyZW5jZSBzdGlsbCBrZWVwcyB0aGUgdHR5DQo+
IGFsaXZlLiBUaGUgcmVmZXJlbmNlIGlzIGRyb3BwZWQgaW4gY29uX3NodXRkb3duKCksIHdo
aWNoIHJlbGVhc2VfdHR5KCkNCj4gY2FsbHMgYmVmb3JlIGl0IGRyb3BzIGl0cyBvd24gcmVm
ZXJlbmNlLg0KPiANCj4gV2VudGFvIEd1YW4gcHJvcG9zZWQgdGhlIHNhbWUgY2hhbmdlIHRv
IGNvbl9pbnN0YWxsKCkgYW5kDQo+IGNvbl9zaHV0ZG93bigpIGluIEFwcmlsOyBpdCByZWNl
aXZlZCBubyByZXBseS4NCj4gDQo+IEZpeGVzOiBlMjVkNDdhNTI2OTMgKCJ2dDogc3RhYmls
aXplIHR0eSByZWZlcmVuY2UgaW4ga2JkX2tleWNvZGUgd2l0aCB0dHlfcG9ydF90dHlfZ2V0
IikNCj4gUmVwb3J0ZWQtYnk6IHN5emJvdCswOThjZWZjMDkxMWM2OGRiNWRhYkBzeXprYWxs
ZXIuYXBwc3BvdG1haWwuY29tDQo+IENsb3NlczogaHR0cHM6Ly9zeXprYWxsZXIuYXBwc3Bv
dC5jb20vYnVnP2V4dGlkPTA5OGNlZmMwOTExYzY4ZGI1ZGFiDQo+IExpbms6IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MDQxMDA2NTU0Ni4yMTA2NTkyLTEtZ3VhbndlbnRh
b0B1bmlvbnRlY2guY29tLw0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWdu
ZWQtb2ZmLWJ5OiBKaWF5aSBaaGFuZyA8emhhbmdqaWF5aTEwMTRAZ21haWwuY29tPg0KPiAt
LS0NCj4gQm90aCBwYXRjaGVzIGFyZSBuZWVkZWQgZm9yIHRoZSBzeXpib3QgcmVwb3J0OyB0
aGUgdGVzdCByZXN1bHRzIGFyZQ0KPiBiZWxvdyB0aGUgLS0tIGxpbmUgb2YgcGF0Y2ggMS8y
LiBXaXRoIGJvdGggcGF0Y2hlcyBhcHBsaWVkLCBub25lIG9mIHRoZQ0KPiA3IFZNcyB0aGF0
IHJhbiB0aGUgcmVwcm9kdWNlciByZXBvcnRlZCBhbnl0aGluZy4NCj4gDQo+IEFJIHRvb2xz
IGFzc2lzdGVkIHdpdGggdGhlIGFuYWx5c2lzLCB0aGUgY29kZSBhbmQgdGhlIGNoYW5nZWxv
Zy4NCj4gDQo+ICBkcml2ZXJzL3R0eS92dC92dC5jIHwgICAgNCArKy0tDQo+ICAxIGZpbGUg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvdHR5L3Z0L3Z0LmMgYi9kcml2ZXJzL3R0eS92dC92dC5jDQo+IGlu
ZGV4IDZhNmViOGIuLjdjZmI5ZDcgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdHR5L3Z0L3Z0
LmMNCj4gKysrIGIvZHJpdmVycy90dHkvdnQvdnQuYw0KPiBAQCAtMzg3NSw3ICszODc1LDcg
QEAgc3RhdGljIGludCBjb25faW5zdGFsbChzdHJ1Y3QgdHR5X2RyaXZlciAqZHJpdmVyLCBz
dHJ1Y3QgdHR5X3N0cnVjdCAqdHR5KQ0KPiAgIHJldHVybiByZXQ7DQo+ICANCj4gICB0dHkt
PmRyaXZlcl9kYXRhID0gdmM7DQo+IC0gdmMtPnBvcnQudHR5ID0gdHR5Ow0KPiArIHR0eV9w
b3J0X3R0eV9zZXQoJnZjLT5wb3J0LCB0dHkpOw0KPiAgIHR0eV9wb3J0X2dldCgmdmMtPnBv
cnQpOw0KPiAgDQo+ICAgaWYgKCF0dHktPndpbnNpemUud3Nfcm93ICYmICF0dHktPndpbnNp
emUud3NfY29sKSB7DQo+IEBAIC0zOTA4LDcgKzM5MDgsNyBAQCBzdGF0aWMgdm9pZCBjb25f
c2h1dGRvd24oc3RydWN0IHR0eV9zdHJ1Y3QgKnR0eSkNCj4gICBCVUdfT04odmMgPT0gTlVM
TCk7DQo+ICANCj4gICBndWFyZChjb25zb2xlX2xvY2spKCk7DQo+IC0gdmMtPnBvcnQudHR5
ID0gTlVMTDsNCj4gKyB0dHlfcG9ydF90dHlfc2V0KCZ2Yy0+cG9ydCwgTlVMTCk7DQo+ICB9
DQo+ICANCj4gIHN0YXRpYyB2b2lkIGNvbl9jbGVhbnVwKHN0cnVjdCB0dHlfc3RydWN0ICp0
dHkpDQo+IC0tDQo+IDIuNTMuMA0KDQpSZXZpZXdkLWJ5OiBXZW50YW8gR3VhbiA8Z3Vhbndl
bnRhb0B1bmlvbnRlY2guY29tPg0KDQpCZXN0IFJlZ2FyZHMNCldlbnRhbyBHdWFu

