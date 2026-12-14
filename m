Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234160;
	b=2ylkF7e1Z07Hd5L4ejD9inhfRO83MafpOWcqS6JyOF1r/tB/DOh9495r6Qz/s4vCwo/2
	 UqJ13f4/QI3mVsKNv01zz8nv82eTcX4AElzGQB8WnOyRkS/1js03iBKKiOCcua0ylmksU
	 Zh0+xQH+G+J46mTxx+h7JG4w4dwXVPCAXMJFEOjJwv+dybB689Gj7EEQOyKac+sCZ2Kie
	 0aw31y50cVoUINcYzcp4UvjJ7XCbcP07UoU/6e1cjOO+DHynYZZ1WL9CBjPSKIPEPOcTm
	 rzcTL805u0+cnz0HY0/eDhjLQEk1FsPoMHLGhduv7/EBhVWgspvRPLM/+OTTQyNe1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234160;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BCU8r0CKU1bCG1zueATE/2qaM5rloeohCd0peyLAPts=;
	b=ZTMpBr2KOBWVG6BPvE/BYAzDH1TF6tCyfp3x9fQbaSYUSX/MeZGc3MHn5hfOKZM4su/S
	 xBpP6yMd6aJzls7MSUbsT4VTeQ7EJBCROvww6DTPGup7XjIWXLPntEh3PdhNsQKUC0E90
	 6GIjPBo7oxu7au/ib0oWd+jMIKt3ohvU53gYqHx4sAUATekiiP9RyttgPhiAR2MYrL0jZ
	 7wCIcfr5J5pWNq4vO/848c867pUB8Ul2Mq1AiWHvwIT+JqVPVbE2rdQWQ5A1np5M3uwea
	 Jibwva7cSsBR/59JEmARx1ZgmQDMPET4BsYRctznXAg8LKj/Gv2j8NQaXYZnhYJC7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fN7p5RLC;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64F6606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fN7p5RLC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797234142; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=BCU8r0CKU1bCG1zueATE/2qaM5rloeohCd0peyLAPts=;
	b=fN7p5RLCbfAq3lHGFoh3IwGxrsg+B3qXMMfdZxv+FdwHMcnb0ZSXq7y1FRjlx+qbEepdEb3ZBxsPCe8hIaS6+AYw9l2jCWRtNJM2br29UtmBqtV+fI7fXvoyYHbQQtFNHdARWG1gnewOKJyz03+SfBPHROQH8s0YYDim95iXNxw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XH82pNS_1797234141;
Received: from 30.74.144.164(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XH82pNS_1797234141 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:42:22 +0800
Message-ID: <5faf5a9f-c753-4751-ac05-925f8b18925d@linux.alibaba.com>
Date: Mon, 14 Dec 2026 15:42:20 +0800
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] leds: sc27xx: Use managed mutex initialization
To: Lingfei Cheng <chenglingfei@foxmail.com>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Orson Zhai <orsonzhai@gmail.com>,
 linux-leds@vger.kernel.org
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-265222@kernel.org>
 <tencent_EAD1B8919F27480FB0721D58D1156C151E07@qq.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <tencent_EAD1B8919F27480FB0721D58D1156C151E07@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/26 5:44 PM, Lingfei Cheng wrote:
> sc27xx_led_probe() initializes priv->lock with mutex_init(), but
> sc27xx_led_remove() destroys it before the managed LED class devices are
> unregistered.  LED unregister queues a blocking brightness update and
> waits for it, so the worker can lock the destroyed mutex.  The probe error
> path destroys the mutex after partial registration with the same ordering
> problem.
> 
> Use devm_mutex_init() so devres destroys the mutex after the managed LED
> registrations have been released, including on partially completed probes.
> Remove both manual mutex_destroy() calls and the now-unnecessary remove
> callback.  Also remove platform_set_drvdata(), whose only reader was the
> deleted callback.  Resources are released in reverse order: LED unregister,
> mutex destroy, then private state free.
> 
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Fixes: e081c49e30ec ("leds: Add Spreadtrum SC27xx breathing light controller driver")
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
