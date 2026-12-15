Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341067;
	b=Ny2cK44F9Ur4TUaOyzLmtTF/cYWIwid3NjZA7Je3iNhp6LUvXYr0/jsus7TtjuFVvpJJ
	 fOLuAGPF1Srh/51Bu23+uMUIzkldchh2rTDV9YUdguXjTho72l3Ruvw+eMye7YpGBqC3i
	 mKf4R2pzcD5sk8ZUIREAt+LzZajuc58AK15A8nfyUACZlScwTWaP7LlqAHNmfhtiPAr09
	 RRuuZfmIXkl8CDCPCigEbswGRTtuUB7GIKJh4Sa0qw3JWJb1rHFexuFZmajnq4E0sjMDK
	 D+y8onnh8KbYw7Tqqpcg4/FuDVZvjRLVI/7hTzA5Flrg2y8Uth5827W6epKha1+yfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Efh0rMrxytuZkqxTmxo1jmf/tDVJ9jnr5b0zsDgGnXA=;
	b=umr7lhOlsIOUUKYSije7hZFHHycNU8J6Bj1QTqtJANsqahabq4CHWx32GPGbUD7S8x/o
	 qC+hzZgBxwPe5GqqgX1xmosxCjQTrKps0EP4WWxaauTmJkmczUpTQVjQLqD7oiMnRN1Dv
	 xYZEr3135YOwt2MULTqSrnVaUPVsgVVsTVf9h5/UPA3CnqWgEGwBKuNG1TmSjOdMPX+pQ
	 oacILFIDbqQW4PTghbmncw+DjfzgAerU8aQNdPRo26S9aqxCNkTzTWV7d6YWvDfE36BEf
	 6WcPkV4tZnjm2UszkXDYkYlB/P4qkn9GlMZxaxgtxcp1P74VlVKOE7lbbI3eVQYKedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNrO7Ei2;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DBC606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNrO7Ei2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341067; x=1828877067;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TpfDMd5CrdZrcpmwpGaYPSQvNfn/rqOWfZkebEXzht0=;
  b=bNrO7Ei2i8plwsRVs5TbH/0cX+Ib9Ilr1/tobXv9nBvAeCa50J2DtXRf
   IIjaE+/ShAbMSMU2QVcj/Qc9TsEGbxgBsX7wxmUDbVIQ/biesFKZNspT5
   rvjgLt8BZPAx97QdjQgFPqkD6Ndrj4KdNrCk2yUKijr7+dG2BWz8labM1
   hNBVPr64orwtF6h2zHm1cE9U9ogBFA5lFxw+cnDKWTYJqGYXefkv5Sw+0
   V/ThakVEtKdQXG9fkRKxbiFLNi2CVaAUZhzNcrs7RVOq3Q+iP56btM3rm
   B7rYUBW+K67+8S8AzvcTpkC/7lqiI8fR6pkbeCvU3KIXhiLiURh0nGNoP
   g==;
X-CSE-ConnectionGUID: Wqjb4gIyQtKjtLevaEz7EA==
X-CSE-MsgGUID: g8KmZ7QMTDurfZ160BxF4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1156137"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1156137"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:24:27 -0800
X-CSE-ConnectionGUID: kxYUs+xVT5qO2s+qNxyy9w==
X-CSE-MsgGUID: 2HV7RiSdRbq5TSbmMH/fgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17098951"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:24:25 -0800
Date: Tue, 15 Dec 2026 15:24:22 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org, Vadim Pasternak <vadimp@nvidia.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Subject: Re: [PATCH v1 1/1] leds: mlxcpld: Unify the close of the comment
 block
Message-ID: <ayE_hqx7Ih8eTCeD@ashevche-desk.local>
References: <20261203165958.1734292-1-andriy.shevchenko@linux.intel.com>
 <179681569454.43862.3234450343949311532@kernel.org>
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
In-Reply-To: <179681569454.43862.3234450343949311532@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 01:10:36PM +0000, Lee Jones wrote:
> On Thu, 03 Dec 2026, Andy Shevchenko wrote:
> 
> > Unify the close of the comment block by indenting it as it's done
> > in more than 5500 other cases in the kernel.

...

> > -**/
> > + **/
> 
> Can we take this opportunity to replace them with the single */?
> 
> Closing **/ is odd.

Yeah, but still a few thousands of the kernel-doc uses double start on close
comment :-)

In any case I just sent a v2.

-- 
With Best Regards,
Andy Shevchenko


