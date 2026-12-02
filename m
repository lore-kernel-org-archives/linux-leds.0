Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237286;
	b=gI4jgqLamxHkSfwdA1nsp/HNAmbeQtICb9yRblMxf1DgIPj2aNf/k6e/8ZoiXFfIbUey
	 Jm6QANl7KVtLA3HDPH3m8+AvJb2tqpEiEFCY7wlb5VH4Vqzo8q43IGzWeKyoqUORUFEa1
	 MymLwONwut7uYa72P7N1pNf3gv5CYBhIzu8rpq4OlnlYyf7hHKxojK77wBVqFInjZNd3i
	 gYK3A+4VjT9USPRGSI248HqpMCLAa0hxAcGusXd4xx1T5+Vyr18DedJwBdQUFQ9fleR81
	 7DHkEk7VEjLYmAu1f1cDUigfFgTtuETQdqFS+olcJs9jkf4p/p3gFnfKjpW5cChFOLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237286;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=1RtVY1VXFNX1/DGhnWjmFs9TV/ADsfzIzujuDWDwEfE=;
	b=qZiLBxr3E5rj4BP2Rk5SPrcwyUCEZxJ2yGnLBFoMRux7W3U5xu+aavToIKYW6cWQPzyE
	 +0T9MkKxtY1LLu69JuUmu86l6xQnBVQeI7tj6lEWxF5o9cqB0HC3mOHGnC9oGyoUS4B41
	 PMyyZS+n5any3ch925KLHHRQgDmnA5S3jTu8NbVy0z8DUpVJ9JQYNRLI4r5YC5darGo8o
	 Lh5iVpB9UXNwrnrfHjegT7jTR3UwPIdNlICoPLUeANyuTuhJj8DP2LDgu/0Pi0XpP5rtK
	 Ig8PFwYIIyft4grK8A8BlGop7qxQ8oegBaRleY3xVA/7PBbclrOeMQTSh5RVc51u1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KcxWBR96;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938E1606A697
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 18:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938E1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KcxWBR96
DKIM2-Signature:  i=1; m=1; t=1796237283;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWxlZHNAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:gcY/cHUFQfCXCAnvxqHpMLknH5L2
   rZddPHmTqcCHDhA0dPIZrN3X6ioJFMi9s9I1xR2aut/qlqgrMdzZnB/YCjH3b/bsV5y4H3uo5iZ
   lgP+Tyj2CXKMusRWPZ5oWU6i5T/doj8wCqOpq0TDSKbjU23l3vSmZ9kG5jZcYiNT17Dkm7v6S49
   aurpU2BX8/VcpNB8CMTSceF6p0EAYR/fXj2fV8y8wuTVSD/cHDsuG2fXCDtidoU6KsY/PKYZoX9
   GLfp9NZtUflOUa9UuNZuNakfUF5d/u575Vy74aVHfGHcMuAERm7vzqrLiH+iZUAgWw3nG67fNfM
   NRnrnEVg9L+HrQ==;
Message-Instance:  m=1;
 h=sha256:
   X13VXZUJGYxUUx9H+nNI42qeoNT9evFtTABfNQjl+X4=:
   1RtVY1VXFNX1/DGhnWjmFs9TV/ADsfzIzujuDWDwEfE=,
  sha512:
   qbZTDLRdbvCX9c6A7jIHrCKI3RmEiuWcIARBiegt+VDI1JqTttBXV/4m3bLjJilZYzNpjdAUUqTuDAuw5w3tMg==:
   6Ono00sCn7YX8dHiZQsm+yMVI+xxU3orhYdtVJ3CswuOcGWwKoiTyVY1xQ7159oRe/7WXG79iTHJehP2Gd88rw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796237274; x=1796842074; i=markus.elfring@web.de;
	bh=1RtVY1VXFNX1/DGhnWjmFs9TV/ADsfzIzujuDWDwEfE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=KcxWBR96RivPP8wT1dt4NrKqcLVK23mj7HzuXRSFABvCnN1xMh/zyw8c3Tq51sww
	 HjMB0UPVceb8G1AA1+F7PemIEDPGz4V0s3IokK1ehbjbu13DJ+CwF/IIW+5h3mhRK
	 OYCtGwZpFQIQVjiMsPRA+a2xur1wKmQs7cFpScSD+CHECn16v1Ni97fKW3v+WX6SB
	 PDVQFpmZ8/ORMMxxXKQ8o9vPy9zYs/IvHfApQdDeQYhWeducTKBF0Tacz15IliQSp
	 Y4keryFpPTWMVNXCGCopMqWdTIBapH3DzFZSs2WlVMqgpq0sqHIC77VF4tpZZhSno
	 ReFlyG1BgbDFyIrv2A==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N30dT-1yc2FT13SX-00ykTJ; Wed, 02
 Dec 2026 19:47:54 +0100
Message-ID: <f18f2c79-eda5-4704-92ca-8942797026d3@web.de>
Date: Wed, 2 Dec 2026 19:47:51 +0100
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
To: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>,
 linux-leds@vger.kernel.org, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, ChiYuan Huang <cy_huang@richtek.com>
References: <20261202181010.3742460-1-congnt264@gmail.com>
Subject: Re: [PATCH v2] leds: rt4505: Put the child node reference
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261202181010.3742460-1-congnt264@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zrULmEII4gk/lNsj5ssBTZfKRUUqELo6Nh/f22hQGNdKEeKxlE6
 mwF2aL077u1dfL6SX6fARJQCIjK4fPLif6ejdE9bfXaFulm6pGlsEfPZeCbqdQ/UWII3tMe
 UUXqzmh41VaMWuhpBkXxeBp60mP3q34eTyWNQONcxWY4hs2bSTPqQwJkvKsRWW17CoICyWU
 y8x3V0jjiF+HRCo/d6c7Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:vkF3tUi01Vc=;s0ajmAfDrqmTcS3VGYQ6qUpbVsI
 oYCZMQ73S10cN4QgQPvOsdHYMQQzcbeToGNyviGpeLOoic4sC3Pn3X8yEGKh2540QVsbmcCX+
 Xs6sqgShIkk4B/sl3v/ArkmbHE7dOH4hEwB+HALGqX7vfYU6yT4/55sfEQRibe1ZuvtHu+MyA
 YXM8Yp3u2TL6Xyeu2lSUzjAdmvpawHWFmI/LYuSzhPeuU3JreytVyPkA6ucMINp7NWIk70GhA
 91KSgK1Y9QakDeQs87EI7bqyY5kAbdHpolFlGDCoE3kR+PpintH9YvBQ4Bzgj44fRI1vYk+ht
 yxBZ4mXtPndjnEfqouoA10J8mlfNI5o+hEH6Tst3DBW/RtWVj+9Y2w+ZGA4p6VMkMFtMEzLUA
 bKI+Gg56NJf1FZ7nBGJlRcTPESvjZTj6QDfkHS8euY8c4qpEl4qPipsw2rjokGwcd/an3vKvh
 A0bswjaAwI5WRHG7VGHUejdGQlBgWMBYOQZ3Smz0p/xB+vggKW/M2kapaFPDvzraPkB/8XxS3
 wx5mkSURvJ7l1/Z71VynvtLLSIEaVmCK+vmV5vjPmnZ5iEA31WOcqL7E+iKshIZp/hNq5mSOj
 sBulQh+3egBfdB+xX4R7ndczPj3juoaGSHt9nEvabFvgOBmAhdR548oyGTLeRoBxQoSvAdPmS
 caCRNSaErbvijjJWIVy/P1vaUcGkvWMMI8d1lZcOufWNIXic5+TImRYrOz3rINZNjX0d0VDvg
 SsGNBIlqy/QZi8bgq6MV4Rs+FjA7d/X7SPXyRvaHoJ5ZkDEiMhp5wocK1WFT8Vqso7pGiPgUi
 mbC8VrU6qB+1Tti2kMZVkY+o0q2iPDdkb7szYEUcvA5J+8v6EUP7RSi9qz90VOPRZLRwyWyTL
 eVcBnNA8NoJ3aodU3wdRRj13oP8Tyli40u1ATSOJRhXOJImemxmGjIAoDGs7ia0dhqhgFyudq
 5zzt9nnTHIsBuoigOXqzDBUH4WJkaVK62ciiidxmNr8kSLHF8vNLPyEZZjAvmaXzRGlow7/+C
 l5HROjU9h3A6nipOFGFm6hhoez9dBipw1GZSfbsN9Qcw3c57NQJWY5EJGGCm1mcz4DjU1uZvm
 xiVYal1cluY3LbBKbs+z1EMdYgmkcYjqP0XCJhTzaCpHgy3br0kCVXxB2TNQ6NBe9V4k+Vfg7
 TUaDJ71vlCI7Idjc2ve/yBK/GGKyI34Y8/SAC85tIcH0orlzt5CvSK86pMB4It220skuqxHlL
 N7bo293wHUn2p3FJKLjm1kDV2JrCf156KtZCjWFCC3YzwfMXX7nJmMTLX6XfBvDi9c0ffkeyR
 4IZWPtVJIo0Le40lZpOJVi+jXeqDjSafvCscj2Y2bEpczRW+0hpMffmJBS96cpDkug1JyYgqi
 hI8QHI0UIEF9z49YA1aqxPSPm2Jm7Irg2qJ7Lj6gmlMuE+e1WVl3pkUYdSzMVx+Kc6638iZcm
 xnZowQ5V3JogckTC03EMXsHLQFtNhB1mMNjLjgQFl0P4eRQSemGTr88vfnTCiV5OQiFuQZPVA
 /3QAJIduutzBSZrTTzvBWy3LHUeeoZQHM9XzGBJxpgxkj75QUTj4W8UKM5J3wQ+wqAkaztmmm
 ZDW8zhpalXKI5BkzKCfMC1A4gJ8MeaPa4+ZUmRmlbH3I/tIy1dmP2jeGEiLfhR/MS93Wm+JD3
 RYj19mwaAb9Adw0UQHuY78avVFzjJM9W25VIngIIiDWaiegT/BeFVYJfxnjCE7S9vrn0E7nmu
 aUKxKFYkjbVB0GdZTGJjssfaGXLVG1qg0E+y9ieYgGA8/bSIgKlM6LwfB3ewqtFWasFccRQ+1
 W2TfsoOHZdOhFAVNYTIt4qCXAXdxNPsPO48SvLJ374TPRSx9t9wy6TCKaQLDrNFWOffd6cOTd
 kKRNlP5GFOMcrTwl+MJvvODTGPmifxTTtUrIjC8BbZknde/QInTxQygTUJuCViaTNntmWqojk
 BJxQx13utFYY1+0MzKOssdC9lGx9JwXKO55cd5eIndDeOc4amqMoXEsoXgsihj97J78D7+ffH
 CU0sYM4194d+v9Ofd+AjwTbfMlMZ7bod5DZeChOEL0xlIAmchBDZiB5mH5wO7dx1kNF64XbPL
 cgJxHGM1ksRUvCDHnknzPCrCQ4SJcDjBuHZpJf0KhJ7fEnCTSGKluwnt+szIHEAK85OMhGME5
 B0GRVczh3AZnyLz6WKUsqd93rtTmrOe6TgixD1a18+MN2vSLYUgtgBvgyJWtBVdSjXyNjzyY9
 KrIpWMvrmJwYNjqa6VTI1iGm+Wul+GzKahZa66VG5xZSvpccD+QyTpws0kfBE6OGLWKvtiHLr
 +F1BX9/ZJ2tssMMfibr08tKeF65/HNwG/5+sqmssbrRp8f2AD8hePFibsbKQZA3LC4clg6959
 v1JMYLw11Qkx0quyF1SHhONRJmVogqgZlY0MllJl1HNnDdSSNR0/7/ueyeMzbnNEUa5JTGV3l
 Jg7+jI9pgI0FRk682a0/KDT1HkwTO9n1WP9tT85gFJNAgqUTV9vY8Ymh3DXTXmVVUSyh8nI0l
 lxuaGFv2nebzzOKnGghjqWrAGcNorZrQRdIGoXy5atLMrWFAKLm+c9c/2jGuxqXauIJtWKDIx
 VoaXhhg80uAwcmhftRuo0sAONwfLfvAoVyw6Qu+kena/uARJT/KGtNH7Q9Bhvdi35/fWerDau
 +CCiNbE98/YX5k6E8q6xDDAJgXQbbiVL7EqHPiyWt1L4rUHb6S+bOlCpw7prGMstHngVaNbf+
 hs+ngmJemiF4aTRqsQODkdbTkgILTD23Ue5sru1vbLB7VrO9n9ZGmIAZjaHvp85ZhbVsO/s//
 Af46RQYKGZ6uFynOpEN19S45sRM3YxsTlqvRmNS1wIElfUUxRrB86JUTJMw8MKD6+Y7UUJ47T
 hifh344GBru3uvP0/Orz9m2ocR0/xqPdUxlAgVYypZnPz46WBlBVsS4CFiYZPA+j4X0xAFXnC
 MPAKMoSp2+a8U0uTkVWs3d1XAiBHAbM9Mn+MAwTOePK3op3+HOnYj5N2dntL9j3NuwdkIXIMe
 94nAzg+g5a/2kQcquEDoArWoeAZQuee2v2OyggHWayn4s47J82qRVEVMR3Z/GgMNInOO/b8sb
 ds6L0fQfeeXUcdrc71SWNmb/k+m+lNrmMjLNpat93fyez6l+qZLAimq1lIBf90z8FiSjZD63T
 +zWZq5JgOaVDQQfR5Hrz9H88Vx1zr7w5eIf97ENXZqSczScWcamQ9quKBudH9ghdZsx1X36Tl
 AG5F30SnCourTbsX4NzknRJsLt91M2D2vfHRrps6uathpL/vW6RnLDRY1OHqzjrtJ1oZtr1dP
 rOcxZGiELlesZaBtQtl0AhN5P4BT8tpI5Th3eaC49iM3fVcFC8iLUdmNQqjesL+BkSH4ndRRc
 EqtQeB0BCoACCVEKM2PVEYzFXCgHbz5sfBPin/dllRLsuf39ylYudAlV0RwpK35+67Bf15lxu
 r/wdFdavuN4IAlMI15Dd9vCc6Dmvn8+MEkIojbdKH5+DUGKfDIkLVLsMkF4zZOwwZXUY2DviJ
 rcoBLOKnpea3i5okKNzv2S69RxR5x+NYK2+oGCt/1SlTma979vBYfMuSmmwyoBdsX+Jqbh7iC
 gxqz+ZcE0k0q2HXZss2M4pAb2fFsVRIdACgx/OEwQ/PqbIaw9YGTJBXWtumBjGvBVJXGZ1FoB
 l4tBcRjDRyCLMRLUsjJSyKwwbGv6Q66A9ff7oZW4Xws7ysNK5eCOcmq1E0iB9+l0+47UYu9gs
 Ca1L6Q9Y2MxRpAtqReI82wBfO1/surDTRn7RFpjBnFDbsB5Iu/P4oYgktLSbJeXPC/g046+UH
 v6gDwoBKYHkDPR7WFByXUNKTvALEeEvpKZByAxxDepkNXoetEphCHzUsF8oiyW/IRzId2HYPc
 Cn9SHxVSik2L1XEMeHzdXPmdU3LvVkavoxW2U5IDV3VB67bDc4A9OpQGdccF1vivD0nqwio7I
 Rd+YHY/xyVlEmHcZe/SWXR2/PeKrk97M/t9M9fnyu/s+3pbp9RYvCV3IE0phKmel4HlTDpwEb
 pDDur4QdNM/Cr0Cd1d5si9jm3Ti5DKg9Bw4auPyNgDdjEVnDzieYp0nwNDQkODzl0BkMxELC+
 wukSeEDmrgtaAIJasyd71dTv8jkLWv5KiE0IFGqkdr64AeZKiqG4Vn3tNFeYYicXFSYUtminD
 6qUUJt3caPvypdCyGYVyC6KpvLkAVDiXrDGfDVvBXCxyTHGabIzxA9LBFsP3QhevH1FVL3IUp
 3cbubUu2y3F7DkVBm4g08RnWvqH9hRsBbZkBB7U2o7oeNnGYukNFSWpCYZyM4kryEQWVExcHu
 rD3dzWRAcakJYpSgV3DFXPXAzS4wWLQjHBGP4YiDVtHQ8gtqBr24sFq24WoI/Xo3PnNpsVHID
 G/NOpOjpt0zUj3243gnwuPWe8THMdXe4vbBv1+OOYYwXshZJ2n4Fm4fgTz1jygYFmUO0ldjjM
 5RxQmvtR4kMikzr3dAx+gascKodmkQNtiLfsvobgzen2ZQF+qcPhHdTXprAUILveYcSWIXVyR
 VALDa7PeVBNWpX32EoZpBh2fBdSISb+YFkppU1hLDf/RdqqTI49V9iWt505w6Ox9LUhwBMNo8
 E2aWuXcW7dV5oIYFvgzWdqtwYIgJH03rf5OX4a4IjhD2cKzYNLniF5A+87zxFqjbCvgB/87bO
 sKrezGE2xxMyaPsE3BWUz73OoXIM5GFgAOGTs4E78NtONlu+GIZFrAePGSfxn/6LEpjz7khGy
 nuvc1qOnSjLFnIDcpWcj17ECK5blrYQs+mldjfskU7Bt6n2k7r2aCarwmnefbace7tiQ4uj27
 jWk3SiPgeiArdnJgGLZ/ZfboFa/5fx5SN55uo5+oIFmTq10tsYpant6g5iNCFM0YwmjzVXcBq
 FPg7LTbOE4GeTDPpPASOHNPIUUfwHtHipoE2dw2n+LeG1AIyj4DqaZucc60+FE8WnoOudSI53
 9db1dtCoUlm3yv3tRkDdtxk8k+/wdQpEsmD0cb+V5HvXyJWoXIjLr4xa1HrmKjrK8FJAaE99J
 MvcbfcdKOgPHCZSRULRlWrq2kHrUcz3je+H4egyF6o32jj73wX88wGUMDCLzOKVwQf1MW8629
 yiohkvKv6W9X687k7ovfF6Z/DPdEBaehei9S668yLvalXwDMGfHT8cgwgNHI2mD1OtWxJCWc8
 Trro8/4KusEj7RxALxpUPPuyck/57xLk+rdMbiY51hzOrVOZg2+h34frpoG/WpSTw39s2/M/z
 VFUH+bDRwHfg1SGNG2RD0Iy0jghzl8yvCdRpK93z885DC/RTP1MHJskKuHayAPWk2+Sx40pBl
 m4iJxZkVrE39U1nL+2la0f0D65IxCZKbtfmGe//Epl3A0I++/oceKbSDQ2pC/VnoSKQRD3MpT
 4d9RIjyzLqeKg/vQyK5fAW/mYicJA1iqvleh74Dp2e0GtJCE5y3HFGYGlvsdQ9m8ZNCq6eRcc
 kxsF9j4FSz9j/ccnLEjQYhToetHQD/XD45jSZpowfrxbkdaHBkM8nDgPzBa+Na1H8F9j/GFiI
 Icx/tvwdFK0kWIQDxABsLpbWS1jaelr4YhW636sorvAY0SBItqrtSzeVhSH1QEeUb5B5AJK+G
 icNZwfqlMPw5WfonwOITL5wCiU491eZQ32K4smygAML8TF0zhLOchEP00FXJCdpsJD73EjzJ6
 gR13tMznwd9avgdyUZkUjEDnzhHEvpGE955XBOsAp3WNLwM6FulzW9YJMviOY9hNhaX34IOyV
 3YfYqxm769v1eyQNW919e66LyWtQIeDkgHhR7tw2++ujUjrdIsh4ohfXxBNJoJW/qmHsYXvQl
 gpiVIolLmKT+o27Q9pvGJU0KqXwWakf48R96ukg2x6aDPRuxiv09q6AhAZz4W60z1kyATDB+c
 FiI19Byy4WT/bqAafOWjz7WPJFEaTfsDV2qvAzxMcFqqHCLcPSo+WaHjdh2zVdH96L6M/r9Az
 iRh2WYeh9AWDA9og2D3hZf22JgqjYHFeUI4uM9ndQI9B7VxJl/3Q19NKUti5kkXa/58ewWgpG
 wsJY4BrLfrYBNYm+Cc9gwLUBWmmtbwlkDq9ZJ0HuXL6MQxjokoK53L3Eotw/c3iTrfwFRt2sr
 010eoeCLm2dov5Caz1Ehnmo8FiTIUk9hfwxP3KCQ3suhXvUEKckQCe2oI67lBfrqp0oyNa1Qt
 +PRpJ3bPf1KNr4Mv+1h++108eqY3FbQKc4Ehf3hHOgQ1GMlXW5K3ciqVs3ERT2PZBSNBf748O
 hDgDTA9gqskd85RxEK7TwqCutYzIfzUZXwSSLUHIg53VbnDGj3bOyqtkoIJpfZJUhJG/ds54u
 m/g9RT+RQ7LKfoQwdqIBGr0Y66UpzHEQuD7dw68SUCT0rebON1Fu5wwCNDYQLDUAZ1FrHOozC
 CktXdVLjP+Kz9DwKifKx/QiNTJSdV8kaO81DExlkEx71sOwopDTRq4N1JM9g9UsL4ZEUFXuut
 np+tiXQpua7W0eYw4YWOghem4f93YYpUzdcYwDOjnJM/AlI0GAYIBEIrN6g8l4y+TvqYXEvQ3
 BCad0Qkn13UCcmBDLo58IvK/yGpwfBlMJkt3V9CQM4BwqJni10QE9MJWMoF1Rg4dXbFU6+06l
 Aq70Mi3M9pyTtYYaHSIuurFWPyKzVOv1Qbz/TiUwuQE/2tTfMbrlEHeMRLmn5ZaDjueo++12z
 MwrzBb8TObfLOcGQ8mKyD6hpYyVH3e0rF+Ikr39tcr5AZHtCZT7ASmsFHf2DzSpKRht3VODSm
 R0AM7ESd8JdUTGwfLVHPnLQW0pJcu7gWFLZAneL1HaNgmnwao4sJSd/PMgvri8utl9bNpirda
 1xDdNJrL8+IQapjIessgQ2LNGjj0G9zowL/PQoZxE8FNwVTGuuPSekQDIVcaFN8j9kTH0V2w2
 EJr0cx9LXiNLyzHq+PHGEvWFvImKUAWkM5LuyQr3zFA3l0rS5dc3cvPgetqpl9TttbbZmPAIy
 1lRnkdj7Des2WO1mEmtFsmwcWmHv18AMRGtG0BbZr8VMcy8Y5tbCCIC3pEv+EMtU893HXkzKl
 1aTGwfMuksEAa4Ve4CQvK5WcNXaYoGNbVYuZapbE6SKQOrfMpXo

=E2=80=A6
> The v4l2 flash sub-device takes its own reference on the node, so probe
> only needs its reference until it returns. Declare the node with
> __free(fwnode_handle) to drop it then.

I suggest to reduce the scope a bit for the local variable =E2=80=9Cchild=
=E2=80=9D.
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/leds/flash/leds-r=
t4505.c#L341-L394

Regards,
Markus
