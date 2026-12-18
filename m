Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584019;
	b=CP/RFG84bNKP1F5kqRvhF0kwvumMce3rjYo2vCBFtSTj+e1zWgCitKcOZ2m/TwB4+c12
	 SQg/IwySafgNuPqIogq3kIENU86Eo9Z4eFIIyK1Q85de7azWLi08JSnwLsJSjA2HT0UW0
	 Lvni9+C0RruxYnhVUXK+s11osYPiyov0u4rXSx+kV5S/KExzAbemZgC13f9Erwb/jzE44
	 cUe4dZF9RFx0oi2TCfHAum6bYg3/Jf/ilixMQfUzlRGMFxeGlsc0ko3pMHqiWuuv653Vj
	 /SFgbObi2IJsjLhtIxz/EkS5G/jBlSWdlXaXNMkPxkhY7Ns58xzRb79NLvvku6RsKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584019;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pXHJcMaGD0QbESrevbiXomm1C8sAuU4DYSNgF8LdFUg=;
	b=c1PYjxwFjSPcv+vjP3GwbEi1rPFqxGa+B9/XjutOaeoeNRi7VplfvMvcu2H0strymYW/
	 tA4gkfltus6BNdZsWEn1FWzA1J8P8sgt4OWvrEN2GnxK6KRRknQEVFHrFVRMkmASo1bco
	 P+4LY8gJ2Hsg4aPi1UciYC1Bt0dafKgX+lFSDazvbkTMQ8iSapYYAbuRgDLqFtYJ+E8Hi
	 7OXytuq3LJQmhJDafzpH8RP+aQDAcNLWjJvioCjbuSsPoZbbDtzTf8hdyNmk8sWg4rcre
	 /4oWE2lZNstm7EqkFDh9/hO3H7m2ausuwIVPBxta2TCywiB20UlS1+cUplGZVnMRsaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APr9ytW4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E46F606A32D;
	Fri, 18 Dec 2026 08:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APr9ytW4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05911F000DA;
	Fri, 18 Dec 2026 08:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584018;
	bh=pXHJcMaGD0QbESrevbiXomm1C8sAuU4DYSNgF8LdFUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APr9ytW4ZddRRLpqY3jtG0M/J/DdBf4WMIJoOpvHSSYfXQMZCK0K5M6wTwxPXZEHo
	 NsOxPwj1FEDTKuYDA3L6PwuUPSJt5sYeTa6YaL3EInYkuhMtJltteP+oxiYkz4C5Yj
	 JsnUOS9pzQOInqOz9O2+F/JpwoiypmltWCJtfMqKyPS+wCZyLZS+15MV3EPFK2s+3G
	 FqJxbbeWop+kka52O3Y2awgslYPFtsvHNHnhV+Nqupp2X1JMcWTI8sAN65wLDXPEp6
	 GAof+/owfXh1GGVEhLLwFGOczCdnnMAqBR1i8G2BOcfIkZNIIgK7il8OhbAZG93+V5
	 xq0Xt8TCtDCAQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xeTia-0000000Cx9r-0DJf;
	Fri, 18 Dec 2026 09:53:36 +0100
Date: Fri, 18 Dec 2026 09:53:36 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] tty: tty_port: release ldisc before shutting down
 port on close
Message-ID: <ayT0kKjVi__6fVuc@hovoldconsulting.com>
References: <20261214163841.2828495-1-johan@kernel.org>
 <2026121754-outthink-oasis-5040@gregkh>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026121754-outthink-oasis-5040@gregkh>

On Thu, Dec 17, 2026 at 03:46:10PM +0100, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 05:38:39PM +0100, Johan Hovold wrote:
> > This series addresses a long-standing known (sort of) issue with line
> > disciplines calling back into a TTY driver after its ports have been
> > shut down. This has been worked around in serial core by checking if the
> > transmit buffer is still allocated, but every other TTY driver is still
> > exposed to the race and people are now hitting this when fuzzing. [1]
> > 
> > Included is also a related fix for a similarly long-standing port count
> > imbalance when hanging up a port that is used as a console which was
> > flagged by an LLM.
> 
> I'm guessing you'll do a v2 to address the locking issues found?

Yes, indeed. I should have replied to the thread to make that clear,
sorry.

Johan
