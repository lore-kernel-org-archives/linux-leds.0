Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270634;
	b=aqUsfC90jvVpJpDEYbwm4VklsMtEJqsgRHdtgDg1IvVgxDrUMCTceK9HwRsLBvr5AHy3
	 4YbG1ktRHrf3j0bYI3qF1lqv98ke9D2Xv7WRSqDhfRURTslsy0GRCN8tJv9GABvoYDxxA
	 FPO/D6+LSnr+gvtF9CbaLOfTIuqwKnXWrnjlNf78wvskdTfm1p30S8wt25gJwaAvRTSZ2
	 hDtbACBxXbO3dRgrv2315izxC1iDuzqwVVRiNB+0SYytzKBZBhY/2S2sHrLBH4qZZVCxO
	 BN6mbW4b4Y/8cT/BWhEWsE5DJMVo03SqS8xOKGUuEHXHrl1GygfPExSXSruwMC96dQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270634;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3jIPFC921Kpzdq3/6LdlqWaXIHfmRIBmZw3plG6ml7I=;
	b=cyqp/enzutm8vGGQvgb8lEYXzxcz0rO/OpTWZL5YlPa4BKMXXlGdwWUaqKxoarkbnatb
	 YbMv91Gb1uBxuO+HMWH9/SWfKTl6FC7eUYml6/h4dqzAAUALI1HZipSKhzpBXUUmqXFQu
	 A6gN13KpEf4Zytb1bLnhG1K5qM+Yrl+I6P9LFwB+wASdBcyW9HW880WjoE+vCdSOJHrg8
	 rpxsr4sj7C1/fkVP1dydtJDI6r7v2mO+ud3UJk7RTSr2V46dSrGU+lu2zZFCh+T8Wx8pq
	 IVa5bP3/kbWEzHM0sDaK8z+VLrUGVrrmP8IVytHwCwZGwXcMfNJK2S4EzuaYZoSnMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BAA606A322;
	Thu,  3 Dec 2026 04:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAnNpcm6hBrpfdFAg--.2024S2;
	Thu, 03 Dec 2026 12:03:50 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: lp55xx: roll back engine sysfs group on failure
Date: Thu,  3 Dec 2026 12:03:48 +0800
Message-ID: <20261203040348.72250-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260701215440.GE2108533@google.com>
References: <20260615064913.58433-1-pengpeng@iscas.ac.cn> <20260701215440.GE2108533@google.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowAAnNpcm6hBrpfdFAg--.2024S2
X-Coremail-Antispam: 1UD129KBjvdXoWrWFW8urWfGw4fZr1DCrW5Awb_yoWxArc_Ca
	48AFn3K3Z7ArsFqayYgrnavrWkJrZ5uryjvFW8AasYy343JF4DXFWqkr1F9ry8AayIkw13
	CrW2qrWfZF93ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbxxFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjfU8-
	B_UUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Lee,

These particular groups are created with sysfs_create_group() on the
I2C client, not as driver-core groups or managed resources. The
failed-probe path calls lp55xx_deinit_device(), not lp55xx_remove().
So driver unbind cleanup and failed-probe cleanup aren't the same
here.

I agree that the extra flag isn't justified. If creation of the
device-specific group fails after the engine group step, run_engine
and firmware_cb already tell us whether that step ran successfully.
The engine group is unnamed; removing absent attributes doesn't
require a separate tracking flag. I'll drop the flag-based version.

Thanks,
Pengpeng

