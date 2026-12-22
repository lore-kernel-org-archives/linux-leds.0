Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955791;
	b=EuiYWlFk39uIES64iBwRbaMPwQFWw8yPWe19r3ge6lj9AWCehycX2iyenu/A5NVMDyo3
	 y+CVXH3qqpcPWR6Wqfzj7AP2n9/JAZcSc1Ge/GsdiTmBch5VYg7pLpt7CQMC2V1vJ1HBK
	 VcCdP7N5D3ah2FzFg8mhtmNvhwJtF9mw7cPPNuJOFbolzqLuwWUj8u39Mlgo/l7KVXa0c
	 jYiQI1Pm60Od4N8oWja/XbgGqlSqQ1u5AA/FyBOO+TnZZf8gNeBvFdjUClDh4MHKRzC57
	 W/DU6RF3qjk3Ru0DduFTvYqLF9TVcG0n/AwEge5j0CV8h6QHMEsMDjMn1+I6l5y2f0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
	b=unRWVVUKyepVYy3ornkD2K0anRqXsW6nUyDDdqIeHLXWIsqcl91D0+LsWV9pplz2pxP4
	 pBn9nhsZ49eM4SSVO4hpWtKIWaoVUO4x0Nw7JYuqfkh3x/oUCCrTOknfKKJSTSzKhdTzX
	 xbHWeSz5mYroN9q61o1ekExDbEMZnY85b8dZKQGGdSWT/j8F8HOkhkxghinlI61VDrIxb
	 N6AF5q0DSfwiLRXiJt/g/RKQuSd2WRKD4vwMQqZZ3IoEIqJcxf0eJX6woubzOjpIcDG1O
	 T+4XsAmREKSNMwdpYudvVTSL48fTU9aj7kr4SpT2rZPM4T+PcXdJW0ZXPgqekhRYS2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26AD606A6B8
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26AD606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso117187fac.0
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 08:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955790; cv=none;
        d=google.com; s=arc-20260327;
        b=C0KLYQoKRLUofe5JO9nYk4uz2lmESEs82njzTVOVqR5neKRSSYwTTepXP0hys1u16K
         EWUly7KT6U5xBPIWjKfoP3ONdToFnEYyeA+sGA288Qn4e9H7aDGqWTSufeua9MO1Es5G
         nCrvZCpCZQMKvphM+i0CLmw6I2f52cCcinVgtBJiy4QEqlplVa7Tk1EzNLvgE7ULK8Xp
         efFwGZRtrDfRVdkZr5y7u+Pb2kbrClKBYNP5kgN+IG2Y6hnRyPNASMrNo3M+U5w8dPwj
         4kurSAM6DvPmN6QTJ2qrlyQ+YoJPGpfqtAEi+BeJoa6+qhA/eNvEl4dt2tnUp2VjZzld
         EoPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        fh=g2wXA4Ax/AwvtdsJzdLX+oocIi1oCU+caAFN4ebjw5k=;
        b=F2NMQs/DHLi5LfFmsACDP+9AJjHfe3E4E+VkO2PtbpVZWpV6WrkMBT5UHeRnHBZ4j4
         SNKceze3UsBGKEgE53y9P/1xFyAPxqOVHSlbaDKUjU26nhe4QzP4UAHqRxRqmLGLzz6Y
         RcJsmePIHq1jYGKej854jTuK0x0Dy0zC79n1anymbU9rim31QVm13oG+IFV1pYuaKo3S
         xpbMTLGOjFDP89RY8cRTQHRrLRfgNvxmi5y/2ntE0rgioEzRaJ4GN34SDHOjwf5ds9NT
         YcfJG0S0tGvApddw64x4wVwfHyx/54mUko9dUxQnmfGI2dsbiRWSP/fuevZTfn/W6lOw
         fOmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955790; x=1798560590; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=aW49wG0y8xMQnPt8g3fUWUZXTQMFYbuK2ehsV+q7pPIW6EQT03k8niqeZ9Yg6OZzUR
         VDTNVZQle+Ytw7ScNe6YmbB/lmNAz3Z6Nij+XQtCrwGCqDWStS09hZuRmwjXcQNHqCl+
         O19OU7bFfix/k9tZgu6NsJj0y4WMp9sBXzWMjg3T+40iPFuXqC51rmIfMwd+U9xjUTzV
         Q9hs3iPdZ3hiaCvLtbxB9M35tc4O/GDAu9PUDIduIycfQpp9MRNhvGTkqHjmOy/P1wqk
         LasfPMy51adj3ovCzDUd7b3YZ2RHKI+EXkOhDeRsdTjeY+/pVFD3oTsdiLuxW2+DS0uQ
         jH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955790; x=1798560590;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=YI6W0BH2rxj48RW4iYAxA3abLWB4ZYJFs5BnajUgjfp28v81xAZtSmYYQoUxMqWnsb
         3iDiR+/RLVL+FgiENJbELQexRO7M8/STGlhxV5CNFKcsN20gm2ZmQXEwr7ke7VpWIiZB
         Kyozrc6OVi/SKgfrMSvkA0LJV43RhcXTlqyJmd+L/24TcMWVJfW8sPB97vpINpTEDptr
         IrG1+iY7PYF8pLjsj0k4MYNSf8fj+ZQrB6orraKwyiqdtowsSCfDCMsTyXY3NPf1bgzG
         A94PQzH2kqOUE088KpV3V7bPmQKSU4C95SQ/7+aHrlmhgS3ix3DQSFxNNmA0Aw8xmq0n
         hx/g==
X-Forwarded-Encrypted: i=1; AL+hErGyV25WuK+zQuFx25KNv6+lCire1+iy9a3vr+Q4dIZrlB6J5ebvLrLiv+6KI6h0vlMQk/Npvb0zbXJs@vger.kernel.org
X-Gm-Message-State: AB4q+uFyyQbyVBr5JzPn7ZE+M3JfuvAPg0WzsrtIBm7g8ssIeT50s8Qj
	Do9feJkL8GmdWyJGrUAurWJ4B62maH7Wnn9D9iNpzKt6zHEP2/wWUF1oK6PAyJc7SX2M5XAIsIv
	wzdn+XrjL8jYVRLSe0FqBkhX41VUtGgk=
X-Gm-Gg: AZFdTZdEOu/ecnjg5K12SJoqsNJAD0ZmsfjNAHvhZo7k/O5W4JwfuF30ujDE/GOObPB
	n4IGp+4Z6HACiODkz+hmr9oKJVvLtSmkX8ApYLjpx6X0R+a2Z/qxYXEwwDWvxpQuYdrGKUyVU60
	sXZQDvVp0Gcfb1Z4H90pZyFxSClU8HykJHn9QSeeN3bCLF2rMwyfYfAoel+kEleg4FBgFYROL6/
	pDGNKqENR2QqymPD7SVTnRKt7PW8hTbL1Ec+iUkT6JngA85Xn21qyziVVvazePCnx29j1Xnvxwg
	rv/ArFPWf7WnZPQTI7K8Cd9BgD1AhllreJYQRqN1j19AWxJCtbiSLF0awTvsKyIPl7FqOLq55x5
	c5OarBBnWJCFL7+OsqIdncBywqOITEdEy4gAyJlmZDvbE1XCLg+tzxO54yA==
X-Received: by 2002:a05:6870:c49:b0:519:92ce:7814 with SMTP id
 586e51a60fabf-51a79a87899mr2183516fac.57.1797955789720; Tue, 22 Dec 2026
 08:09:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:49 -0800
In-Reply-To: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:49 -0800
X-Gm-Features: Aa3M54oh8jbjJxPL1FrLJU5nwPnjN819ToWCsnHPIlNetXECTf1lU9Fm6hxVsEc
Message-ID: <CANiBRxfy6OV2x_axsYo=QWq45tKWxCQSxwwGNAS=U-oiW5rnJg@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should provide all the data of regmap or just re-use existing one.

I reused the S2DOS05 configuration in v4, but that left a duplicate
of the uncached S2MPU05 configuration and no upper bound. In my
local draft I kept both existing configurations intact. S2MPB02
has its own 8-bit regmap through LDO_DSCH3 (0x32), the end of the
common register range [1]. The entry at 0x65 is variant-specific.
INT1 at 0x01 is marked precious to avoid incidental reads.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/include/linux/mfd/s2mpb02-private.h#L26-L81

Best regards,
Jiang Tianyou
