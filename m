Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823619;
	b=EDVWZ1HERKLFWoof6Tg11dFtDffp5dwNIK+F7L+NRdYYYftn94eGakH6LN8KuJ0kGXwe
	 KgxESXHEWkQCK3qr1SVqqXseTsQ52ZtJ40hOHiSbKGKv+75l07zqc1o0hsjjprPSk8GX7
	 imjKt7stbnKqDD+SomA6CN4DWiFjt+sWxWeO/2A2YCyuN5cdbCpJ9jmLj2UFZf4MPkVP6
	 qMu+Z/ZEPz+VG+RaJYr1avFwPZkZrFjGJy7uheY2uSPlX5lFoL31zVoZDuTZu3+Pzd5Sl
	 z5bgRTgDu/xuUoEn75jLi1+K7wXeqiDYLXqmtFrum5c6EUExyiludk3Y4+Zqb/Fra0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
	b=eD0uEjwmEadIKp38X+TAoevZdZIidnxCpPl1woGq98+KhponWfsKB4fSKX/uzGS2MpLg
	 vRT+6Xk/uaXrFdlm0uRdovE9zANw2b8xzjGKiQjJkDdLa8Mwip7wQKQA8ti4gCvoQJprt
	 9PFPMhIkRU8vbS0ug1fqa8PQVRkbPZh7Tpt7g9JoHAWCJ3uiH8f3+xs6WHBEvqN8KGw11
	 S9eb9x+//cz0z2u9h9E9SnVaL5njfijCJQh+xmoTlsvmuGCCzRA++XNk7V0noOH0AKS18
	 tDkgf55fLPGrJuF+WpK3Ha9jU12PI9AdCjYL7KpY8OImW5iw0oPtLG33orxb6f3FKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6187B606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6187B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKudZ122
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952643d2dffso1193477985a.3
        for <linux-leds@vger.kernel.org>; Fri, 01 Jan 2027 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823618; x=1799428418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=sKudZ122bFkxybz4fFiY1W/glfs3UVOkumUvGdUCjC9WGGTPPbnv9DfFs0VtNTDOhF
         GR124pf+6i1q124Yxw2SEiL8Qi9frAiAf/4WjTQRuKqywIwm09jtkHPy4szfgSaWInOm
         Dsjd2jsaOVLJRrS7f67gj8Q11mhUHb9w9vm5OFskaGeABXSjp0qM8xZsjKkXSUM8nUPm
         1y9UG9lbfuJ2ako6btVhVpschzWq1aRQ8F/wQkTNyi+hVKeLnWFvOK0lbcOs0CVwbH4D
         0QQgMAT7Q6nkmt8YTDnfkQkx08M+6fHuuGWmsHQ0k3NfadXzYi4IbIxxzpwQPpDQ2zIz
         FOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823618; x=1799428418;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0bb5NWGmvIYhC0qMmyIuFfHFlT5KSzaDl55KRKSXN1U=;
        b=n2gZVxPG+m4/hy7A0VHf0E84ITKjsKuAytDqySBjOyHc7NqjSj3sRLZAm7GzUnFrAS
         XMatmryHLXgCLyEXYnatGtJe1R+Di2dYtngiTB3s6vSSYYvmq90ytvhQC+Ova54l0Pf8
         FntksXMxp8PJy2Id/CEE9Ar3pDoq5ry78LrN/dXXNjD+46ZF8+1WGhMFUgbEfFGJYwXv
         f6DoDydLdd8IJK1JvHLYpe/cFsKJ+T5krVfJwFvcUplwqPiViWf9xRBTvKRIhDpfhTLn
         tSrJwf+3yMdNMgcbwpNtfRqafNgZFOgIqTGG0ExY1B5lgFk/umWlQ43qh2161NOORsgj
         UGdg==
X-Forwarded-Encrypted: i=1; AL+hErEjs2peT7Q30Hceh0iyhSl/dZBMHIXCHEuOQ3UvRmtbkP2kTIT9u2P+8fC9qTl0ziEeWU9ZAfvloAWk@vger.kernel.org
X-Gm-Message-State: AB4q+uE59UR9p+bFh0djd7+EFQ7wyrCdxWt+nPdJyFnAs0ZlD/cHrNEg
	bnPiMgguNBiTb2+8OmmgzhooNxKZyhvid368wzlr70mmi8qPg2EQnJ5e
X-Gm-Gg: AZFdTZevElnGKf4uaFQGVH9yvqtff2Xsq8VQbksbuWbM/HybLCoEDswXU/1Y+UAFJyC
	w9N3wm4OrKHr4s3W+wzooZXhEjRBkwZU3LfADoJlmCzcjcYtsqVZWI/egxNmn5mMyQry6JNmjWN
	dVhi1K+9YRtmK6PoeJyENWjoxbEleVYSq4PJGqHQs7s4AcZpVmMMXct3+RQqkL+LtEacTKDvGnV
	cjPTq/peZyj0fEBCuvJh9Cs5f1eTGJ6AuiuvBU8t443pNJxir4NXxcSRtrr2d6FOO8e6VlQebnu
	VvwD9Tyrm1ObC6pGt7df6HzKzigdGCkww3KGCG0RHpR8qzTxl+QSvv3t579vTAUFq7I4xDBGzhG
	CdXeeDuFLUP7dZbgjrgKmp7yu4QSf0eQ7iwBwLyrrEGraBwoAY6csM7pf78ZbKXh4lnbbJtIeRh
	lz3gJQmAJ+Y5duKVYRPyCNc10KZcXiZGzNjIJn1Ico025tuKLBSLoqF2x2fUiG+xddKofcT6Jvu
	gszKJVVHDURK0cyNkh8kIMlXc+njnsg+3DOA0BueL4T5NeEvmvnRqUt/DOW0G2wKj4/Sy4Fp7rj
	qy6WpOlSgmRy/CPxdToACT8vfv/K16vGa37PGATWR0NVFHzOE4EwlyneU9njXTGOrPyrp6hkokR
	Wzw==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr6007732985a.15.1798823618317;
        Fri, 01 Jan 2027 09:13:38 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm1066851885a.42.2027.01.01.09.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:37 -0800 (PST)
Message-ID: <af62689f06ab32d1b21c8b429a7ef6e9.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 17:10:02 +0000
Subject: [PATCH v2 0/2] leds: qcom-wled: add support for PM7325B
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

v2 of "leds: qcom-wled: add support for PM7325B" (first posted 2026-12-27,
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/)

Changes since v1:
- Split the DT binding change into its own patch (dt-bindings: prefix)
  ahead of the driver patch, per Documentation/devicetree/bindings/
  submitting-patches.rst.
- Rebased on latest mainline (4282ca8931bb).
- Ran scripts/checkpatch.pl and scripts/checkpatch.pl --strict on both
  patches: 0 errors, 0 warnings, 0 checks.
- Recipients regenerated with scripts/get_maintainer.pl on current
  mainline; devicetree list and DT binding maintainers added.
- Patch 1 explains in the commit message why qcom,pm7325b-wled is not
  a fallback of qcom,pm8150l-wled (different peripheral offsets and
  interrupt; the pm8150l compatible could not match and operate the
  block correctly).

The PM7325B/PM8350B PMIC (Motorola Edge 2021, "berlna") integrates a
WLED backlight controller sharing the PM8150L WLED5 programming
interface. Patch 1 documents the qcom,pm7325b-wled compatible, patch 2
binds it in the driver. Tested on Motorola Edge 2021 with a downstream
v7.2.9-based kernel carrying the same driver change.

Leonardo Brstilo (2):
  dt-bindings: backlight: qcom-wled: add qcom,pm7325b-wled compatible
  leds: qcom-wled: add support for PM7325B

 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 drivers/video/backlight/qcom-wled.c                             | 1 +
 2 files changed, 3 insertions(+)

-- 
2.47.3

