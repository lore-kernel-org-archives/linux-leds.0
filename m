Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341104;
	b=gfXkOte41+PSjj/S2SNqY5iC4ICleCELiWW1oCHvGEP1h72p6q7wKG3OQNeSRkIgFGwH
	 3oDge/oRQ+8A3VfDuCE3v1z3w5XL4hcbfN+KuIgxvZ+dV1xyGaY5n3nnZlk6q2k1cWRex
	 7H9YmcW8MHQBuI03IDxxEOQjYMdzO0QYMzFmEM842AiYka7/xr8cZbXRjvD3LV4f99kjA
	 xkft/eE3uHJDhy+jxEdBpscUk+SPQNHTkLA9IZQhI/aUw0iKlFHjIXKn/fAqr2iy6b7uA
	 G4TSkOMwiDD8GxS4jaE7FF8SI21rV1CjI/Hfu0oEg6gOy3bwWxELn1Y+/vGPlyWN0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eYaBk4qgmDfFyJ8dhq1M+Zng8qWJY4K8JauAGPJC7TU=;
	b=EGw8rjWwaMLKhA3o9++u6urmGEKVWSKo75fzC8SnSHzxBsNLVeE3/4fF8dFRj/WJCA/C
	 +YT7U/ItR+a5utg/sqgMsv6aQGTwQHHTwDwS24aO6JiF6WEg5w5UBED4dtjQvCdCXJeFX
	 aU6MkNR+hZVO1782tZx70GhSl+5kviO2gcyQFM2IW/ZI9mCoSrwqFl76k47eeEQgKZ4ph
	 awF/oFDDuDtQLN4PYyvCgcjqOwrs2zvoJ4/CKGqr642UQJacyr1ytrHdJNmTanuSzd2Hb
	 Kj0TqJKwULoVB0Own7tCcz5LP+bkDo7M5OZLDMZNpIcjgoa/qJFLJd8iDuS0aICn+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBnf3Szs;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C60606A33A
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 13:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C60606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBnf3Szs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341105; x=1828877105;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=eYaBk4qgmDfFyJ8dhq1M+Zng8qWJY4K8JauAGPJC7TU=;
  b=kBnf3SzsfVjITTdL/KYSBS0TIqu1Z3+bpr3LDMbQULb9AuB0aXAwrX+q
   7S/0xoeqkwvqaPrPl4KCRZ4JM2bKmaEpBVAtAU20/D36iaAB2gSiyYnUX
   H6pr0NEs6xw5QCw/srJ4vSCcvbG3E3mc91w6ar6jfmaXo7gZjAUMkFIi7
   wLTmVeDqCQIRyABrjIUZ7lMGAkyJ8fF0jR6wxEaQ3woNCeb8X/ZA1nLnd
   dVSZhFr98qkKnekiitB7oRmi4QJjGfigaaxnD5U3poRUKZm5TCLqzy09w
   hHLvHgwJZGMTc8dbuN9MRftFfYViU0FaanERRK+WgxXv8PbDuBEu0qlvZ
   Q==;
X-CSE-ConnectionGUID: ahJTiPXtTnmvFrlQ/h98tg==
X-CSE-MsgGUID: ouBrja5+SjCoNFA+p54SuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6416660"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6416660"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:25:04 -0800
X-CSE-ConnectionGUID: 1b325IzQRYSTvLZ8sFq0Aw==
X-CSE-MsgGUID: TJKp4pK4SLKJQyU+qsJAaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16803267"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 05:25:02 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 4C5899B; Tue, 15 Dec 2026 14:25:01 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-leds@vger.kernel.org
Cc: Vadim Pasternak <vadimp@nvidia.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 1/1] leds: mlxcpld: Unify the close of the comment block
Date: Tue, 15 Dec 2026 14:24:36 +0100
Message-ID: <20261215132458.3460928-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Unify the close of the comment block by indenting it as it's done
in more than 5500 other cases in the kernel.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

v2: dropped double star (Lee)

 drivers/leds/leds-mlxcpld.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/leds-mlxcpld.c b/drivers/leds/leds-mlxcpld.c
index abb416364c0e..52f48d4ca619 100644
--- a/drivers/leds/leds-mlxcpld.c
+++ b/drivers/leds/leds-mlxcpld.c
@@ -66,7 +66,7 @@
  * @offset: offset for LED access in CPLD device
  * @mask: mask for LED access in CPLD device
  * @base_color: base color code for LED
-**/
+ */
 struct mlxcpld_param {
 	u8 offset;
 	u8 mask;
@@ -77,7 +77,7 @@ struct mlxcpld_param {
  * struct mlxcpld_led_priv - LED private data:
  * @cdev: LED class device instance
  * @param: LED CPLD access parameters
-**/
+ */
 struct mlxcpld_led_priv {
 	struct led_classdev cdev;
 	struct mlxcpld_param param;
@@ -92,7 +92,7 @@ struct mlxcpld_led_priv {
  * @base_color: base color code
  * @brightness: default brightness setting (on/off)
  * @name: LED name
-**/
+ */
 struct mlxcpld_led_profile {
 	u8 offset;
 	u8 mask;
@@ -108,7 +108,7 @@ struct mlxcpld_led_profile {
  * @profile: system configuration profile
  * @num_led_instances: number of LED instances
  * @lock: device access lock
-**/
+ */
 struct mlxcpld_led_pdata {
 	struct platform_device *pdev;
 	struct mlxcpld_led_priv *pled;
-- 
2.50.1

