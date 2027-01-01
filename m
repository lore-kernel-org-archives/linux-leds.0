Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790243;
	b=4qu1xfd1NRr139KeHI5c6htIY32g8HJ+Bv9hxCMRtLnT9BzsBijUpqdAQeIrFRSuHo+L
	 TNzZK06ZQnxNPH5ip6rNYnpmQFA4GuvE0oIrKND1zXEFR8q1lDs80E/PwXotJG/hK6QWf
	 M7okWpv2STiH1RwX+krGDU+7Nrnsj42sZ62VQ7pK/P8a02siD7K6+9EfgAgW0+HWxLC2m
	 bKHYGoEMeEIAMdwr2DshRYTEIVigPPFMwxmJznR4ZXdX++/fkWpu7MFkyaWU7HNpUPRIv
	 sVXNJhzXhJi/2+ArxuECj+ticPH5Y69SvcfbOo73A9zg/WfCDZQdPQ3iuq4gYLRjkXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
	b=3MqegMNSXmTLnoyHaHBBjiUfOuswRJtEzsd6cZPy2HrjcywFdRiqdIJ3N8tNfYFsLihy
	 3ZdHoHFxk2Va6pG5rzRHJF9y4xd3HxSOsLi8SHhrOPGsP26/PgQmlnCcJlcvPUu2MEJMx
	 oxDAdq+H1o/fTNBNx5Zlnc+qpYPTGIKBHN1IZK88y3vWKQ+4fkCdy1uSBgP1wWmVvehpt
	 i0UH7DLjiBeYym/LQorhnQ3sBHx9nOAR5/BGfVHkkh0Wt2F/N7CqoPMJn6/zlm9T6Fm4y
	 lQO5Mf4iD8RY1sz+PSaUq/Vspq1c6UZm3RiBDWx1xWq8eKhMXU1BbQNOGBwyzEkxTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg8xaa4w;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B50E606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 07:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B50E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eg8xaa4w
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so60806731fa.2
        for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 23:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790241; x=1799395041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
        b=eg8xaa4wCCei6EisW434P4ExJSTx1dbOhr7Q8r3l4W1KnEaKJ1rlUkPazszWhi0+dp
         ZEHFk119oB/g1BZoHeXUxHZr0dep5wEGOuR6VNR5C7DkCWoqfgoruR+3rgrNwXu8mkqp
         GK4l9MhR0fEmXvBNKLbnJFo33s9gcES96DQd5DE8iKewbJcge81ujZ+7r8S2L9L6FDH/
         MtADrKHnEzk8g7Aro1CGFq2kXDryOeAr1BeGypXfrTbxVBX/QYRJVwY26b7BLp9/xydB
         XCvGLv+6lRh/9py90b6DW6C/Yof0qiB4jGKQwsaCwab1VoBLoZMUM9bfsJVPyWQYjj0G
         ZMVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790241; x=1799395041;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ixkt59/gQ7SXLXGbYnPo0ZoYOSC2Z9qGsXOHRKS646U=;
        b=2QQK2GwT02cg8/U65iTx0CdWQ2GJ0b7jA51mEOJgFHg2SB7fBMh1Y5xaogmmG78fhD
         XY2AdbsWMY13twvscvbsiFzmJZsgLL1DauRhyxY2catPPGQ5aZ5SoQXfJ/4aOdQK2t+B
         Fg/2iNj2BVjniL+I5bEv6NbX9gANHGmwez66r9BDPNftollHRwW63KbDze3iekvWsNRw
         929Y3P1O0+TYcohgyYVxHO5vA0oSnTe3wPOsxaoTQ/4Pj08H2LXWpp1tJCNClhizqrxZ
         Wzn89ntHvgoS8TBCkzrT4qt+ccThsUFoZj5ET6+ywpOoR/7HC1wESeH8V9Xbdqs9QXlk
         u4Vg==
X-Forwarded-Encrypted: i=1; AL+hErFYh6CGHtcESCxtjxsH5XNz+63sZcGhxMvm9bIXscpAsIbE2a3GW/0trhUlb9UG9rkLRSIGS5HMJ8rL@vger.kernel.org
X-Gm-Message-State: AB4q+uGSp/bKpKqfhF1D7WOff09PSCLnUTZyAEmj+cECwB52q2vwZpQ8
	l/BnS0C8yFhrRl8szEN6dk9Ka4HQ5Spho3sJwxoZRKgJCr+G4RgNL2ci
X-Gm-Gg: AZFdTZfBgkZpVTRpKBhplf/6kqOq0A/IvoxxnzL2nksnPkUd4HWmXufUVVv/UQhtrVM
	u+7oamnldQi8qaNauSgG8Lkb9amtInkvpaaCEeEL+VT2CFW+UMcKLN/byK8W22DfETqzIt8H7ty
	zFmXseyJVxDzrAW+5EGYE4bvT1bGlnU6YzAYxIxKnf43VbRZC8VQy42C4FTqeSZOlgnaZocI3GP
	OnxGDiVhxl7LBXA5ga9FgsuwP619qd+5lojm5QqRGgaFqLZEeJC/3qveiJAW+855kPWC64oa7w9
	905SPoCSwfbt86/+8m6lYwm5Zc/hodfkJOWXf9hCIK2bvzmCQMQ3UaLwmVadeZr1TR0USSXcECE
	IIa1CjVNXKSS1yMk/3X2ljC9fHWxmVFovFfQK7qWXT9zclVmKMDerNiyKkal5nQOZI9EUxyb9i+
	w8Q+Re5k/bNHzr0Q+l6u9TPclp8TWEgh5aYK4btIX18Ybe49fLhnMeVr30uvrxGOV9nFVUmL8tO
	QfrHt4/yi7TBU245JgsrFflbQojsGbT1XqV2Vx0/C5m3TOZ6ybwMD35TYVVQeaj9EYkWAvcAKEt
	nKqmGwZJrK3EPRyJcNRE5nS2uT8vWoGkIfvbOE/Ychye8kmLLIY=
X-Received: by 2002:a05:651c:1593:b0:3ac:efb1:6def with SMTP id 38308e7fff4ca-3c253b5ca59mr72233201fa.12.1798790240677;
        Thu, 31 Dec 2026 23:57:20 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:20 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 0/2] power: supply: chagall-battery: fix LED and polling errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074556.176-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch 1 moves the Chagall LED I2C writes to sleepable callbacks.
Patch 2 keeps battery polling active after a failed status read.

AI helped review and draft the changes. QEMU/KUnit injected the errors;
no Chagall board was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

