Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756773;
	b=PS5sHSXeOyudnlQBnBXZ+4cNeWRrUPpbkHrCK1jcqwq8uGaElKd0QL7tYzEq6vZM2uID
	 k++oFQhzo2vqmLKzR9Q+xZNhYPRA79CzRxPn7hHs++uMhUj+w539jXsgAX0GW1QrdUVwd
	 V+n0/l8lXCEQ91jGV0zSc0ONK1O7ROKnfkuaGsOYKwoSRDDKDhFBM8e/Zey5rxDlgpLw5
	 te7piWYmbvfYsrOaTWwWavuDKTa/LkocLotX5awa6WgNbUkEumFkSlLr+jehf8V1kQsi7
	 zuXSOxirr5PElZtWNRdRtjNqtiIvce2BSNqmKOjH4DJCK1290if7N/jwvhbUiVWQ9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C2E++B6rUOpA0PIivmW69Tm5mimD2lFY1SYNqA1siDA=;
	b=jiqqve1AOr9CR8oTd2guijP8ppPC4BuZUNxWeZCA0/qFXTT6rkf6rjsBs5520we6u4DY
	 0UROXeDSpZkFMuT0Yca9yszUS5nXMWj5AxnqR72JyvXNY5ighYpqYY8ack7X6dmpyuzeS
	 ir+WEfNmt5hMNOxkaRZyC4LLa87zS7KQPGaoyrnmp529a7fDL6DM9Tw3DmYhNQ3RaeD9R
	 CQ437S+8dscQT3hqBdJcBtsqu+GZKsxFviMjCEgtDL/7KJDyeiE9+6C0cRiiYJNCYecs7
	 4zs4mEU+RXIhMCsu9PKQbZyoMSHne2jVaYeDi8gWMvRDvb5ubRVDTuPy/xVx1eKfpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvymVCUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5374D606A330;
	Tue,  8 Dec 2026 19:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvymVCUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99A81F0092B;
	Tue,  8 Dec 2026 19:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756773;
	bh=C2E++B6rUOpA0PIivmW69Tm5mimD2lFY1SYNqA1siDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OvymVCUCL4Gjw2kpAuADm/ji66FcdZJmSyFe8DId0ZWjQEcvg59WQ2Ll1y5xHwMjc
	 qmbjnCs5Y4ytII7qm+JYd9a59ptzaOvS8erpRlgwar9JXf706733E3/bkQdqiQoPF1
	 zo8CyBhGdCX1b6iox7xcf+3ep4bcqEV93UTM6h0yS1OFfsAaU5oW2bCqePuMhcgXC7
	 QPKxW/O16tecdfYYh8o9BGX8PZRm8RbkcMnG2gRgS9LC5ewxqDi+0cDZXRmFYtHKvA
	 Ker8oPZpCHvT45wR54yjiuFnm1P9gInIQQYvoTnVQ8DD5cqvoMFZrhuWvn0OU/d2Vi
	 dKiS+5N+zFdcg==
Date: Tue, 8 Dec 2026 13:06:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Fenglin Wu <quic_fenglinw@quicinc.com>,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pavel Machek <pavel@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
Message-ID: <179675677119.1892882.12912294199935455861.robh@kernel.org>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
 <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>


On Wed, 02 Dec 2026 18:00:03 +0100, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> The PMI632 flash block is a two-channel variant of the PMI8998 layout.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
> NOTE: there seems to be some connection to the charger in downstream,
> seemingly throttling both the charger and the flash under high load.
> Implementing this may impact bindings in the future, but doesn't seem
> necessary for the immediate functioning of the hw.
> ---
>  Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

