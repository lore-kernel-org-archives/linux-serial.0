Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187887;
	b=e5SRaUCSNwhFgMTe+4Hw+PVxUYNyqhkGrzepCNoN/sKk30YRvFot9G68fsaGKRsROMuj
	 L8Kq599ORJxX2RlK2amPQhJ0pZMxMDFhriE12i0A3PqxJDjAqLutSN1jJb8PmhMBVC5Dh
	 Z+VF+MQo6v52Hpw6aHOJ8mj7H2P2N68NGhR2d6EyqekQ1PoXy/sAOOZiL5IUhCcuv6OA8
	 QNs3lmd4qqzEvHi665M9sj1iZNtTSTdZIx1T5KXClBa+5seN/LhRVAdEmuegjf3Inilki
	 fJfY2E6n3vgrH39Bht+knCDdtNpjqqRJHItvtUZcL4UElbmroLa6ebUu7blOp/J1XTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=76U+GZc1FkEDb5t/BYQqW7iC93eHWmY4V3hsXWqT3nc=;
	b=YmLkO/BOrV0hNpKuHFHT2WhpqcxSWo2P7JSYTvOnISTKuFjFpiTlnT+e7VI6W0WmxK1o
	 4ZDT5B2wX/XkWG9OHglaz7eW6qj0tOBvWBNDNjBNNWhK9g+DvZQnDt9Z5F2K+XlYHf1Ho
	 1+8poKU/6ELtiFFQgGrPyh542+zmT3sWm7f2Jkaza2T64aYNBBvms4qDeSwFdJWo3LMjo
	 kaD++NfwVi7fg+lJlTP+9Wj5Y+LWr9JmBU7uu7edv3x0NxlWAKrWvPe8/wWFU/HnwkjRb
	 m4hQ1yQSPkGIt+wusVOZZ2XRhOr/buPZmAeileJyDIuGrsD9GbQeuaWrfZmd2OKzx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fBAHmQq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED48606A31A
	for <linux-serial@vger.kernel.org>; Fri, 25 Dec 2026 08:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBAHmQq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F38D1F000DA;
	Fri, 25 Dec 2026 08:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187887;
	bh=76U+GZc1FkEDb5t/BYQqW7iC93eHWmY4V3hsXWqT3nc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fBAHmQq/A542p6kLxvCSrnWeuZWse3qxhbhkj9t96sZBhyG54nemHHJsyB7Hwdj3/
	 hdSkQgYhDfNhbdlWyWBqRzF13JLCar8EXxOUfkwQ1UdQ+rnBe+DrOYj5GYM8Q54Fct
	 vz0DVkJCWU3f+WHBUvLvRB9bD/mFDu42EcUJ6QYIOsnY2Gw1rICKB1JyyQbhloFlZe
	 A48ZOqmzla7L4q4o6slM4OAIf2OrrUGN9xFOVv/39ZPccgCUnSLlNdQfSsWBaPARvt
	 NeloLPnfynyJRn5otV5Lr94jZC6wotuTxY60rsJ482FXapgOSj8Brt/FisxJphcMCt
	 v3DfkD5cYYFMw==
Message-ID: <sashiko-outbox-288077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] fcntl: store the thread group's pid as the file
 owner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261224083726.13969-1-dennylin0707@gmail.com>
References: <20261224083726.13969-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:38:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fcntl: f_owner_tgid() races with detach_pid() and can clear
  f_owner->pid
--

commit afc50d19b54f772368626b35d213b681eae5f4e7
Author: Hungyu Lin <dennylin0707@gmail.com>

fcntl: store the thread group's pid as the file owner

This commit updates f_setown(), f_setown_ex(), and internal __f_setown()
callers so that PIDTYPE_TGID file owners store the thread group's struct
pid instead of an individual thread's pid.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 3b2fb2fa6a4b7..0ee534f3711e8 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, =
enum pid_type type,
>  }
>  EXPORT_SYMBOL(__f_setown);
> =20
> +/*
> + * F_SETOWN and SIOCSPGRP name a process, but have always accepted the I=
D of
> + * any of its threads. Use the thread group's pid instead, so that the o=
wner
> + * stays valid for as long as the process lives, and F_GETOWN reports the
> + * process ID.
> + *
> + * Must be called under rcu_read_lock().
> + */
> +static struct pid *f_owner_tgid(struct pid *pid)
> +{
> +	struct task_struct *task =3D pid_task(pid, PIDTYPE_PID);
> +
> +	return task ? task_tgid(task) : pid;
> +}
> +
>  int f_setown(struct file *filp, int who, int force)
>  {
>  	enum pid_type type;
> @@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
>  		pid =3D find_vpid(who);
>  		if (!pid)
>  			ret =3D -ESRCH;
> +		else if (type =3D=3D PIDTYPE_TGID)
> +			pid =3D f_owner_tgid(pid);
>  	}
> =20
>  	if (!ret)
> @@ -250,8 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned l=
ong arg)
>  	pid =3D find_vpid(owner.pid);
>  	if (owner.pid && !pid)
>  		ret =3D -ESRCH;
> -	else
> -		 __f_setown(filp, pid, type, 1);
> +	else if (pid && type =3D=3D PIDTYPE_TGID)
> +		pid =3D f_owner_tgid(pid);
> +
> +	if (!ret)
> +		__f_setown(filp, pid, type, 1);
>  	rcu_read_unlock();
> =20
>  	return ret;

[Severity: Medium]
Can f_owner_tgid() return NULL when racing with process exit and silently
clear f_owner->pid?

CPU0                              CPU1
f_setown()
  rcu_read_lock()
  pid =3D find_vpid(who)
  f_owner_tgid(pid)
    task =3D pid_task(pid, ...)
                                  release_task() -> __unhash_process()
                                    detach_pid(..., PIDTYPE_PID)
                                    detach_pid(..., PIDTYPE_TGID)
                                      WRITE_ONCE(pids[PIDTYPE_TGID], NULL)
    task_tgid(task)               <-- reads NULL
  __f_setown(filp, NULL, ..., 1)  <-- clears f_owner->pid, returns 0

Neither f_setown() nor f_setown_ex() checks for a NULL return from
f_owner_tgid().  When force is 1, __f_setown() drops the existing
f_owner->pid, stores NULL, and skips updating f_owner->cred and
security_file_set_fowner(), returning 0 instead of -ESRCH or keeping pid.

There is also a data race in task_tgid(), which performs an unmarked read
of task->signal->pids[PIDTYPE_TGID] while __change_pid() clears it with
WRITE_ONCE().

Reading task->signal->pids[PIDTYPE_TGID] with rcu_dereference() (as
get_task_pid() does) and falling back to pid or returning -ESRCH on NULL
would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224083726.1396=
9-1-dennylin0707@gmail.com?part=3D1
