Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001582;
	b=YBqb80qzldU2EdWCzYHmvJf19c0OTVS8N8GieKC/HZPN10dGZDkjUFD1/WiWNi5xbhxr
	 kYhie1mzINXY5Y633e5VI6TMIvwLXvhVDpiZiKBAOKbEazMl/OhPoUYSn/0G2O+DK5Xy9
	 WQddYN5JU7e+MzfYYGMMePjusMzMyD5UgBU2YSk0VyOnFkC1K9CiQHfQO/nGZfac9DnE+
	 hpXUE3t08nGnqiiwSG4W8DATRaecH0avjayrPRqn8adh3nHzV+2NARbxhyPZSqecesNSx
	 VBiHZeJC/zqDXbyKfS8rkYiZttrJ957K4Waox2c3pZ2Tqcd8SbqP/FFmAIRTerAFXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2pl/yMt52BhXcVUhvbP8GAmtHwRBkVSn/tkGUlBhUVA=;
	b=pEL2yqCB548DcXbVuRE1w7MmX2Iv/AS4Qu2/jircIWNNYVwP96NIrQfU2pwMdjdFjFSX
	 k1g5iprIVLPi5GEoFP1KsPL9RKFIg5f/SfeKKRQ53X8Lhz5bBO9HKv8J1mQQCCqdGbEir
	 nS1ZgrdRHmJ/G92tR6v93IMSdqH4l4aeQVkQJAf1rnbYy4zulvzlT4nHFM1hizPGrgzlx
	 E+ym279ewpsHOrXauY80RLg98hR1/rC9PP2bAOhEtnF2UaJMwLr8XmPtX4u1wPBMB0o1N
	 Aci7SAwlXluw/Pm4emmuO6uLdsRlr/S4q56fA4yG9bL/xdEirI+CPcmlDebw+UnsFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="na/7yj9s";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AB3606A327
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 01:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AB3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=na/7yj9s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796001582; x=1827537582;
  h=date:from:to:cc:subject:message-id;
  bh=//BGMM8X00vQnoHg1CU/8WceCO4i6al7fxEt1UVAJC8=;
  b=na/7yj9sHonjWrxEYRACCCMh+HSn2K9lvjEtV6kw0jWro4crm4SDJ6wL
   Cb2SxK9Z3IMSuV5Q6F22cP+AMwLmWGlu4cUkCsLxz/GyctE7RNJp5GXo+
   ERwN9zqXqB5+hKNxr/9bkBhfsr5huDVe2FF6gwqf7m5ogWxb/8fjkJAOP
   ykaS/aipv8xiF+BIaLw2I/j9psJHAIw0Fy0FEzGux7pVPd/3cHpKDmpvr
   apJOxKBZuhfp/iH3Et+rw7zLSn4+8BSFDzH3b3EDhegg/RK//q22xcL91
   +lutiihx1ulOZQe9QnJL0ZAO4ZVwsiW42CrDiH6w59wNY0Nq93LVB64l/
   Q==;
X-CSE-ConnectionGUID: eBleT2TVQBu9+jtyPd2GmQ==
X-CSE-MsgGUID: 0Xkcjr4SRUucIfxcmpVU9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4841093"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4841093"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 17:19:42 -0800
X-CSE-ConnectionGUID: f4guEQMdT/S0NLWRworPGQ==
X-CSE-MsgGUID: KjVvPbnIRR+nvb1Lyc8c7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13348907"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 29 Nov 2026 17:19:40 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXq3N-00000001Zll-1uFn;
	Mon, 30 Nov 2026 01:19:37 +0000
Date: Mon, 30 Nov 2026 09:19:01 +0800
From: kernel test robot <lkp@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org
Subject: [lee-leds:for-leds-next] BUILD SUCCESS
 5d3bdf40e316f47e7e3f8220b97bbec658852a96
Message-ID: <20261130091901.mlKIQ5C6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/lee/leds.git for-leds-next
branch HEAD: 5d3bdf40e316f47e7e3f8220b97bbec658852a96  leds: is31f132xx: Add support for is31fl3206

elapsed time: 1145m

configs tested: 336
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-10.5.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-14.4.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2002-20261127    gcc-14.4.0
arc                   randconfig-2003-20261127    gcc-12.5.0
arc                   randconfig-2004-20261127    gcc-14.4.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2308-20261128    gcc-16.2.0 sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-8.5.0
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2002-20261127    gcc-16.2.0
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    clang-24
arm64                 randconfig-2001-20261127    gcc-8.5.0
arm64                 randconfig-2002-20261127    gcc-8.5.0
arm64                 randconfig-2200-20261127    clang-24   smatch
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-10.5.0
csky                  randconfig-2000-20261128    gcc-9.5.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                 randconfig-r2311-20261128    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261127    clang-24
hexagon               randconfig-2000-20261128    clang-24
hexagon               randconfig-2001-20261127    clang-17
hexagon               randconfig-2001-20261128    clang-17
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon              randconfig-r2304-20261127    clang-18   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1005-20261129    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2001-20261127    clang-22
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2003-20261127    clang-22
i386                  randconfig-2004-20261127    clang-22
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261128    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2300-20261128    clang-22   sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2101-20261127    clang-22   cocci
i386                 randconfig-r2302-20261127    gcc-14     sparse
i386                 randconfig-r2306-20261128    clang-22   sparse
i386                 randconfig-r2310-20261128    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2200-20261127    clang-18   smatch
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5407c3_defconfig    clang-17
m68k                  randconfig-2000-20261127    gcc-11.5.0
m68k                  randconfig-2001-20261127    gcc-13.5.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                 randconfig-r2309-20261128    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-14.4.0
microblaze            randconfig-2001-20261127    gcc-12.5.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze           randconfig-r2107-20261127    gcc-8.5.0  cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                           eyeq5_defconfig    clang-17
mips                  randconfig-2000-20261128    gcc-15.3.0
mips                  randconfig-2001-20261128    gcc-13.5.0
mips                  randconfig-2002-20261128    gcc-15.3.0
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2100-20261127    clang-24   cocci
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261127    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261127    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261127    gcc-8.5.0  cocci
nios2                randconfig-r2303-20261127    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261128    gcc-13.5.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc             randconfig-r2110-20261127    gcc-10.5.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc               randconfig-r2300-20261127    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261127    gcc-8.5.0
powerpc               randconfig-2001-20261127    gcc-9.5.0
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc                     sam440ep_defconfig    clang-17
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-8.5.0
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261127    clang-24
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2104-20261127    gcc-15.3.0 cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261127    gcc-11.5.0
s390                  randconfig-2001-20261127    gcc-8.5.0
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2005-20261127    gcc-8.5.0
s390                  randconfig-2200-20261127    clang-18   smatch
s390                 randconfig-r2105-20261127    gcc-13.5.0 cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                   randconfig-r2108-20261127    gcc-16.2.0 cocci
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                             titan_defconfig    clang-17
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-8.5.0
sparc                 randconfig-2001-20261127    gcc-8.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    clang-24
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64              randconfig-r2301-20261127    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13
um                    randconfig-2001-20261127    clang-24
um                    randconfig-2200-20261127    clang-24   smatch
um                   randconfig-r2103-20261127    gcc-14     cocci
um                   randconfig-r2109-20261127    gcc-14     cocci
um                   randconfig-r2305-20261127    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261128    clang-22
x86_64                randconfig-2001-20261128    clang-22
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261128    clang-22
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261128    clang-22
x86_64                randconfig-2100-20261128    gcc-12     cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    gcc-14     cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261128    clang-22   sparse
x86_64               randconfig-r2307-20261128    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261127    gcc-8.5.0
xtensa                randconfig-2000-20261128    gcc-8.5.0
xtensa                randconfig-2001-20261128    gcc-13.5.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
