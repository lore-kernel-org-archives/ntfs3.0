Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174828;
	b=I3D5pnwkj8y4oR4Yg3+hZxfr5agjDCTCd42flxi64ffucZEsObA92/6uMAgmzuK0e10y
	 4rgsMR1etIrrz9kEsSAwc60Zdi/LHt0EwDxd8QDEUU2qt/mJB9HWfchvvmVbOFV300tqz
	 JrYeqjQ15lXAye4EfIAFJQsdmORJbSGLlsARtJhgs4lpVclhsUdRRKf+A0/M1ARSGjXrC
	 1ccbVRbVEttfwiQZb9eK6KeZN3kbR9eQq/b9+hCpjBXZH+H23N1qH4/4SiC9/SmVEVDKj
	 tjy9nEHZ8e7gtcV4D1OvSmgSYMrLp9F/TcWDpr4LQlXIghs1bvzltBrG/xDKvD6q3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174828;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qPgOTkyph8vfM6KMkwkDKDK6NsQu6A3hcbb8YndqL/4=;
	b=H7vRSmbelBF6nFNPwSQ2ISOD7S8fR4ytABOmb899v9I4SXqgB20qsTz8VyYBE8+aQh10
	 nomV28fCJNOtB4wESNzYElbYMPl4vTQ3H4+0icXYoxFVVjWI2es9JmcW9F4M2x98nb3uG
	 kApWBNJES6qJKKAW9OG+rqBim6LprwHI7ykEdzLKnKNfZ8S9lESB8cDRoaEnZBAcHqn1U
	 mY4ETa16ID+KAuQ1UdmP7oXFjyrucWkR/Gvn+EOGdpmFZpKSNPbZn/j6uiaKHTdF+EFZa
	 pvOWTh3E0qQY/eWAuaVfHEzVoVImsfb40Gnsxt4F59kUGfvz3Q5pqBxzjYU4NX4tSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkUoMEai;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4126606A321;
	Fri, 25 Dec 2026 05:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4126606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkUoMEai
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798174826; x=1829710826;
  h=date:from:to:cc:subject:message-id;
  bh=qPgOTkyph8vfM6KMkwkDKDK6NsQu6A3hcbb8YndqL/4=;
  b=jkUoMEaiEoCakf64YeI3MZzz475YQm1Ut6WZLdFm2w7YKFAYKrn0EhrH
   Q6DdIEFvPz5srX70VsOtsRTdnFTjjy0Q7BJcercYRLGT82+S5LoUz32lB
   be6av4MKhbmi9jAucZEko0vWV/ULiHDQmKCFD6q0aZnqE5p33dYV3IHJg
   Tkj8aAj/HSQYMTQHb/Kz+w4iAnlbxnCgA1yvNvFhZXvYNZ7VhY7EZIHXP
   i4l0h4+j4AMhKZcdRL0aOAfuCqh+MJh5NKfoi/V1lzBqPACBtSva9YAbL
   e5rxFhCwJugcu7OrPRRxQFTiD0j1fgAHvc6Vi4ZgQI4XhcmeOfs2cIA+3
   A==;
X-CSE-ConnectionGUID: j9k5ztjzSSSq4/x52YorTw==
X-CSE-MsgGUID: 72QQ/l4WQmuhI+8ljUjZbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7179294"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7179294"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:00:26 -0800
X-CSE-ConnectionGUID: zH0o8cmcSPuB6msKZ/kWfg==
X-CSE-MsgGUID: W03cQNUvR7uz+qyqyP5xXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19434808"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 24 Dec 2026 21:00:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgxPh-000000002C7-3RVV;
	Fri, 25 Dec 2026 05:00:21 +0000
Date: Fri, 25 Dec 2026 05:59:27 +0100
From: kernel test robot <lkp@intel.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: oe-kbuild-all@lists.linux.dev, ntfs3@lists.linux.dev
Subject: [paragon-software-group-ntfs3:master 42/43]
 fs/ntfs3/attrib.c:1397:25: warning: 'step' may be used uninitialized
Message-ID: <20261225055310.bKqZ0jlW-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: ntfs3@lists.linux.dev
List-Id: <ntfs3.lists.linux.dev>
List-Post: <mailto:ntfs3@lists.linux.dev>
List-Help: <mailto:ntfs3+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs3+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs3+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs3+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: 45ebf3c460d9971a86acd23b220a239a7a214099 [42/43] fs/ntfs3: account for delayed reservations in the cluster allocator
config: sh-randconfig-2001-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225055310.bKqZ0jlW-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225055310.bKqZ0jlW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225055310.bKqZ0jlW-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   fs/ntfs3/attrib.c: In function 'attr_data_get_block_locked':
>> fs/ntfs3/attrib.c:1397:25: warning: 'step' may be used uninitialized [-Wmaybe-uninitialized]
    1397 |         if (err && step > 1) {
         |                    ~~~~~^~~
   fs/ntfs3/attrib.c:1012:13: note: 'step' was declared here
    1012 |         int step;
         |             ^~~~


vim +/step +1397 fs/ntfs3/attrib.c

10d7c95af043b4 Konstantin Komarov 2026-02-16   991  
10d7c95af043b4 Konstantin Komarov 2026-02-16   992  /*
10d7c95af043b4 Konstantin Komarov 2026-02-16   993   * attr_data_get_block_locked - Helper for attr_data_get_block.
10d7c95af043b4 Konstantin Komarov 2026-02-16   994   */
10d7c95af043b4 Konstantin Komarov 2026-02-16   995  int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
10d7c95af043b4 Konstantin Komarov 2026-02-16   996  			       CLST *lcn, CLST *len, bool *new, bool zero,
45ebf3c460d997 Konstantin Komarov 2026-11-19   997  			       void **res, bool use_da)
10d7c95af043b4 Konstantin Komarov 2026-02-16   998  {
10d7c95af043b4 Konstantin Komarov 2026-02-16   999  	int err = 0;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1000  	struct ntfs_sb_info *sbi = ni->mi.sbi;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1001  	struct runs_tree *run = &ni->file.run;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1002  	struct runs_tree *run_da =
45ebf3c460d997 Konstantin Komarov 2026-11-19  1003  		use_da || !sbi->options->delalloc ? NULL : &ni->file.run_da;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1004  	u8 cluster_bits;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1005  	struct ATTRIB *attr, *attr_b;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1006  	struct ATTR_LIST_ENTRY *le, *le_b;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1007  	struct mft_inode *mi, *mi_b;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1008  	CLST hint, svcn, to_alloc, evcn1, next_svcn, asize, end, vcn0;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1009  	CLST alloc, evcn, alen;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1010  	u32 fr;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1011  	u64 total_size, total_size0;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1012  	int step;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1013  	enum ALLOCATE_OPT opt;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1014  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1015  	if (!run_lookup_entry_da(run, run_da, vcn, lcn, len))
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1016  		*len = 0;
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1017  
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1018  	if (*len) {
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1019  		if (*lcn != SPARSE_LCN || !new) {
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1020  			if (!is_compressed(ni) ||
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1021  			    (run_lookup_entry_cmpr(&ni->file.run, vcn, lcn,
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1022  						   len) &&
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1023  			     *len && (*lcn != SPARSE_LCN || !new))) {
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1024  				goto out; /* normal way without allocation. */
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1025  			}
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1026  		}
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1027  		if (clen > *len)
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1028  			clen = *len;
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1029  	}
a8b0c9fc3a2dba Konstantin Komarov 2023-11-24  1030  
10d7c95af043b4 Konstantin Komarov 2026-02-16  1031  	cluster_bits = sbi->cluster_bits;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1032  	step = 0;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1033  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1034  	le_b = NULL;
be310476e8868e Konstantin Komarov 2026-07-30  1035  	attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA, ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1036  			      ni->file.ads.len, NULL, &mi_b);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1037  	if (!attr_b) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1038  		err = -ENOENT;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1039  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1040  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1041  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1042  	if (!attr_b->non_res) {
099ef9ab9203df Konstantin Komarov 2025-12-26  1043  		u32 data_size = le32_to_cpu(attr_b->res.data_size);
456189f9c714de Michael Bommarito  2026-07-11  1044  
456189f9c714de Michael Bommarito  2026-07-11  1045  		/*
456189f9c714de Michael Bommarito  2026-07-11  1046  		 * A resident attribute is copied into a single page below
456189f9c714de Michael Bommarito  2026-07-11  1047  		 * (alloc_page() + memcpy()) and mapped as a one-page
456189f9c714de Michael Bommarito  2026-07-11  1048  		 * IOMAP_INLINE extent by ntfs_iomap_begin().  mi_enum_attr()
456189f9c714de Michael Bommarito  2026-07-11  1049  		 * only bounds the resident value length against the MFT record
456189f9c714de Michael Bommarito  2026-07-11  1050  		 * size, so a corrupted volume whose records are larger than a
456189f9c714de Michael Bommarito  2026-07-11  1051  		 * page can report data_size > PAGE_SIZE; copying that many bytes
456189f9c714de Michael Bommarito  2026-07-11  1052  		 * would overflow the single destination page.  Reject it.
456189f9c714de Michael Bommarito  2026-07-11  1053  		 */
456189f9c714de Michael Bommarito  2026-07-11  1054  		if (data_size > PAGE_SIZE) {
456189f9c714de Michael Bommarito  2026-07-11  1055  			err = -EINVAL;
456189f9c714de Michael Bommarito  2026-07-11  1056  			goto out;
456189f9c714de Michael Bommarito  2026-07-11  1057  		}
456189f9c714de Michael Bommarito  2026-07-11  1058  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1059  		*lcn = RESIDENT_LCN;
099ef9ab9203df Konstantin Komarov 2025-12-26  1060  		*len = data_size;
be310476e8868e Konstantin Komarov 2026-07-30  1061  		if (res) {
be310476e8868e Konstantin Komarov 2026-07-30  1062  			*res = NULL;
be310476e8868e Konstantin Komarov 2026-07-30  1063  			if (data_size) {
be310476e8868e Konstantin Komarov 2026-07-30  1064  				struct page *page = alloc_page(GFP_KERNEL);
70d3855594cf6e Mihai Brodschi     2026-05-11  1065  				if (!page) {
099ef9ab9203df Konstantin Komarov 2025-12-26  1066  					err = -ENOMEM;
be310476e8868e Konstantin Komarov 2026-07-30  1067  					goto out;
be310476e8868e Konstantin Komarov 2026-07-30  1068  				}
be310476e8868e Konstantin Komarov 2026-07-30  1069  
70d3855594cf6e Mihai Brodschi     2026-05-11  1070  				*res = page_address(page);
70d3855594cf6e Mihai Brodschi     2026-05-11  1071  				memcpy(*res, resident_data(attr_b), data_size);
70d3855594cf6e Mihai Brodschi     2026-05-11  1072  			}
099ef9ab9203df Konstantin Komarov 2025-12-26  1073  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1074  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1075  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1076  
c1e0ab3789215a Konstantin Komarov 2022-05-13  1077  	asize = le64_to_cpu(attr_b->nres.alloc_size) >> cluster_bits;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1078  	if (vcn >= asize) {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1079  		if (new) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1080  			err = -EINVAL;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1081  		} else {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1082  			*len = 1;
c6132696772839 Konstantin Komarov 2025-12-26  1083  			*lcn = EOF_LCN;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1084  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1085  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1086  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1087  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1088  	svcn = le64_to_cpu(attr_b->nres.svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1089  	evcn1 = le64_to_cpu(attr_b->nres.evcn) + 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1090  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1091  	attr = attr_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1092  	le = le_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1093  	mi = mi_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1094  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1095  	if (le_b && (vcn < svcn || evcn1 <= vcn)) {
be310476e8868e Konstantin Komarov 2026-07-30  1096  		attr = ni_find_attr(ni, attr_b, &le, ATTR_DATA,
be310476e8868e Konstantin Komarov 2026-07-30  1097  				    ni->file.ads.name, ni->file.ads.len, &vcn,
be71b5cba2e648 Konstantin Komarov 2021-08-13  1098  				    &mi);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1099  		if (!attr) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1100  			err = -EINVAL;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1101  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1102  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1103  		svcn = le64_to_cpu(attr->nres.svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1104  		evcn1 = le64_to_cpu(attr->nres.evcn) + 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1105  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1106  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1107  	/* Load in cache actual information. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1108  	err = attr_load_runs(attr, ni, run, NULL);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1109  	if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1110  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1111  
69943484b95267 Konstantin Komarov 2024-06-03  1112  	/* Check for compressed frame. */
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1113  	err = attr_is_frame_compressed(ni, attr_b, vcn >> NTFS_LZNT_CUNIT,
e2705dd3d16d10 Konstantin Komarov 2024-10-08  1114  				       &hint, run);
69943484b95267 Konstantin Komarov 2024-06-03  1115  	if (err)
69943484b95267 Konstantin Komarov 2024-06-03  1116  		goto out;
69943484b95267 Konstantin Komarov 2024-06-03  1117  
69943484b95267 Konstantin Komarov 2024-06-03  1118  	if (hint) {
69943484b95267 Konstantin Komarov 2024-06-03  1119  		/* if frame is compressed - don't touch it. */
69943484b95267 Konstantin Komarov 2024-06-03  1120  		*lcn = COMPRESSED_LCN;
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1121  		/* length to the end of frame. */
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1122  		*len = NTFS_LZNT_CLUSTERS - (vcn & (NTFS_LZNT_CLUSTERS - 1));
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1123  		err = 0;
69943484b95267 Konstantin Komarov 2024-06-03  1124  		goto out;
69943484b95267 Konstantin Komarov 2024-06-03  1125  	}
69943484b95267 Konstantin Komarov 2024-06-03  1126  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1127  	if (!*len) {
45ebf3c460d997 Konstantin Komarov 2026-11-19  1128  		if (run_lookup_entry_da(run, run_da, vcn, lcn, len)) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1129  			if (*lcn != SPARSE_LCN || !new)
c380b52f6c5702 Konstantin Komarov 2022-10-07  1130  				goto ok; /* Slow normal way without allocation. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1131  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1132  			if (clen > *len)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1133  				clen = *len;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1134  		} else if (!new) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1135  			/* Here we may return -ENOENT.
c380b52f6c5702 Konstantin Komarov 2022-10-07  1136  			 * In any case caller gets zero length. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1137  			goto ok;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1138  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1139  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1140  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1141  	if (!is_attr_ext(attr_b)) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1142  		/* The code below only for sparsed or compressed attributes. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1143  		err = -EINVAL;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1144  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1145  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1146  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1147  	vcn0 = vcn;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1148  	to_alloc = clen;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1149  	fr = 1;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1150  	/* Allocate frame aligned clusters.
c380b52f6c5702 Konstantin Komarov 2022-10-07  1151  	 * ntfs.sys usually uses 16 clusters per frame for sparsed or compressed.
c380b52f6c5702 Konstantin Komarov 2022-10-07  1152  	 * ntfs3 uses 1 cluster per frame for new created sparsed files. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1153  	if (attr_b->nres.c_unit) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1154  		CLST clst_per_frame = 1u << attr_b->nres.c_unit;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1155  		CLST cmask = ~(clst_per_frame - 1);
c380b52f6c5702 Konstantin Komarov 2022-10-07  1156  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1157  		/* Get frame aligned vcn and to_alloc. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1158  		vcn = vcn0 & cmask;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1159  		to_alloc = ((vcn0 + clen + clst_per_frame - 1) & cmask) - vcn;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1160  		fr = clst_per_frame;
4ef75fe998262d Konstantin Komarov 2026-10-07  1161  		if (vcn != vcn0 || clen < to_alloc)
c380b52f6c5702 Konstantin Komarov 2022-10-07  1162  			zero = true;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1163  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1164  		/* Check if 'vcn' and 'vcn0' in different attribute segments. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1165  		if (vcn < svcn || evcn1 <= vcn) {
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1166  			struct ATTRIB *attr2;
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1167  			/* Load runs for truncated vcn. */
be310476e8868e Konstantin Komarov 2026-07-30  1168  			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
be310476e8868e Konstantin Komarov 2026-07-30  1169  					     ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1170  					     ni->file.ads.len, &vcn, &mi);
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1171  			if (!attr2) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1172  				err = -EINVAL;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1173  				goto out;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1174  			}
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1175  			evcn1 = le64_to_cpu(attr2->nres.evcn) + 1;
9a2d6a40b8a1a6 Konstantin Komarov 2024-07-18  1176  			err = attr_load_runs(attr2, ni, run, NULL);
c380b52f6c5702 Konstantin Komarov 2022-10-07  1177  			if (err)
c380b52f6c5702 Konstantin Komarov 2022-10-07  1178  				goto out;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1179  		}
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1180  
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1181  		if (vcn0 < svcn || evcn1 <= vcn0) {
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1182  			struct ATTRIB *attr2;
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1183  
be310476e8868e Konstantin Komarov 2026-07-30  1184  			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
be310476e8868e Konstantin Komarov 2026-07-30  1185  					     ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1186  					     ni->file.ads.len, &vcn0, &mi);
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1187  			if (!attr2) {
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1188  				err = -EINVAL;
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1189  				goto out;
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1190  			}
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1191  			err = attr_load_runs(attr2, ni, run, NULL);
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1192  			if (err)
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1193  				goto out;
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1194  		}
d7ea8495fd307b Deepanshu Kartikey 2026-03-19  1195  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1196  		run_da = NULL; /* no delalloc for compressed file. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1197  	}
c380b52f6c5702 Konstantin Komarov 2022-10-07  1198  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1199  	if (vcn + to_alloc > asize)
c380b52f6c5702 Konstantin Komarov 2022-10-07  1200  		to_alloc = asize - vcn;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1201  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1202  	if (run_da) {
45ebf3c460d997 Konstantin Komarov 2026-11-19  1203  		/* Allocate delayed clusters. */
45ebf3c460d997 Konstantin Komarov 2026-11-19  1204  		err = attr_allocate_clusters(sbi, NULL, run_da, vcn, 0,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1205  					     to_alloc, ALLOCATE_ADD_DA, &alen,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1206  					     1, lcn, len);
10d7c95af043b4 Konstantin Komarov 2026-02-16  1207  		if (err)
10d7c95af043b4 Konstantin Komarov 2026-02-16  1208  			goto out;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1209  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1210  		/* inode_set_bytes(inode, inode_get_bytes(inode) + (alen << (cluster_bits)) */
45ebf3c460d997 Konstantin Komarov 2026-11-19  1211  		ni->vfs_inode.i_blocks += (blkcnt_t)alen << (cluster_bits - 9);
10d7c95af043b4 Konstantin Komarov 2026-02-16  1212  		goto ok;
10d7c95af043b4 Konstantin Komarov 2026-02-16  1213  	}
10d7c95af043b4 Konstantin Komarov 2026-02-16  1214  
e8b8e97f91b80f Kari Argillander   2021-08-03  1215  	/* Get the last LCN to allocate from. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1216  	hint = 0;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1217  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1218  	if (vcn > evcn1) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1219  		if (!run_add_entry(run, evcn1, SPARSE_LCN, vcn - evcn1,
be71b5cba2e648 Konstantin Komarov 2021-08-13  1220  				   false)) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1221  			err = -ENOMEM;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1222  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1223  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1224  	} else if (vcn && !run_lookup_entry(run, vcn - 1, &hint, NULL, NULL)) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1225  		hint = -1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1226  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1227  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1228  	opt = zero ? ALLOCATE_ZERO : ALLOCATE_DEF;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1229  	if (use_da)
45ebf3c460d997 Konstantin Komarov 2026-11-19  1230  		opt |= ALLOCATE_USE_DA;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1231  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1232  	/* Allocate and zeroout new clusters. */
45ebf3c460d997 Konstantin Komarov 2026-11-19  1233  	err = attr_allocate_clusters(sbi, run, &ni->file.run_da, vcn, hint + 1,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1234  				     to_alloc, opt, &alen, fr, lcn, len);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1235  	if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1236  		goto out;
45ebf3c460d997 Konstantin Komarov 2026-11-19  1237  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1238  	*new = true;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1239  	step = 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1240  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1241  	end = vcn + alen;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1242  	/* Save 'total_size0' to restore if error. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1243  	total_size0 = le64_to_cpu(attr_b->nres.total_size);
45ebf3c460d997 Konstantin Komarov 2026-11-19  1244  	total_size = total_size0 + ((u64)alen << cluster_bits);
c380b52f6c5702 Konstantin Komarov 2022-10-07  1245  
c380b52f6c5702 Konstantin Komarov 2022-10-07  1246  	if (vcn != vcn0) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1247  		if (!run_lookup_entry(run, vcn0, lcn, len, NULL)) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1248  			err = -EINVAL;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1249  			goto out;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1250  		}
c380b52f6c5702 Konstantin Komarov 2022-10-07  1251  		if (*lcn == SPARSE_LCN) {
c380b52f6c5702 Konstantin Komarov 2022-10-07  1252  			/* Internal error. Should not happened. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1253  			WARN_ON(1);
c380b52f6c5702 Konstantin Komarov 2022-10-07  1254  			err = -EINVAL;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1255  			goto out;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1256  		}
c380b52f6c5702 Konstantin Komarov 2022-10-07  1257  		/* Check case when vcn0 + len overlaps new allocated clusters. */
c380b52f6c5702 Konstantin Komarov 2022-10-07  1258  		if (vcn0 + *len > end)
c380b52f6c5702 Konstantin Komarov 2022-10-07  1259  			*len = end - vcn0;
c380b52f6c5702 Konstantin Komarov 2022-10-07  1260  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1261  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1262  repack:
be71b5cba2e648 Konstantin Komarov 2021-08-13  1263  	err = mi_pack_runs(mi, attr, run, max(end, evcn1) - svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1264  	if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1265  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1266  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1267  	attr_b->nres.total_size = cpu_to_le64(total_size);
45ebf3c460d997 Konstantin Komarov 2026-11-19  1268  	inode_set_bytes(&ni->vfs_inode,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1269  			total_size + ((u64)run_len(&ni->file.run_da)
45ebf3c460d997 Konstantin Komarov 2026-11-19  1270  				      << cluster_bits));
be71b5cba2e648 Konstantin Komarov 2021-08-13  1271  	ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1272  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1273  	mi_b->dirty = true;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1274  	mark_inode_dirty(&ni->vfs_inode);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1275  
e8b8e97f91b80f Kari Argillander   2021-08-03  1276  	/* Stored [vcn : next_svcn) from [vcn : end). */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1277  	next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1278  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1279  	if (end <= evcn1) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1280  		if (next_svcn == evcn1) {
e8b8e97f91b80f Kari Argillander   2021-08-03  1281  			/* Normal way. Update attribute and exit. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1282  			goto ok;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1283  		}
e8b8e97f91b80f Kari Argillander   2021-08-03  1284  		/* Add new segment [next_svcn : evcn1 - next_svcn). */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1285  		if (!ni->attr_list.size) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1286  			err = ni_create_attr_list(ni);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1287  			if (err)
910013f7c7ba9f Konstantin Komarov 2022-10-07  1288  				goto undo1;
e8b8e97f91b80f Kari Argillander   2021-08-03  1289  			/* Layout of records is changed. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1290  			le_b = NULL;
be310476e8868e Konstantin Komarov 2026-07-30  1291  			attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA,
be310476e8868e Konstantin Komarov 2026-07-30  1292  					      ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1293  					      ni->file.ads.len, NULL, &mi_b);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1294  			if (!attr_b) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1295  				err = -ENOENT;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1296  				goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1297  			}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1298  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1299  			attr = attr_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1300  			le = le_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1301  			mi = mi_b;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1302  			goto repack;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1303  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1304  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1305  
910013f7c7ba9f Konstantin Komarov 2022-10-07  1306  	/*
910013f7c7ba9f Konstantin Komarov 2022-10-07  1307  	 * The code below may require additional cluster (to extend attribute list)
910013f7c7ba9f Konstantin Komarov 2022-10-07  1308  	 * and / or one MFT record
910013f7c7ba9f Konstantin Komarov 2022-10-07  1309  	 * It is too complex to undo operations if -ENOSPC occurs deep inside
910013f7c7ba9f Konstantin Komarov 2022-10-07  1310  	 * in 'ni_insert_nonresident'.
910013f7c7ba9f Konstantin Komarov 2022-10-07  1311  	 * Return in advance -ENOSPC here if there are no free cluster and no free MFT.
910013f7c7ba9f Konstantin Komarov 2022-10-07  1312  	 */
45ebf3c460d997 Konstantin Komarov 2026-11-19  1313  	err = ntfs_estimate_free_space(sbi);
45ebf3c460d997 Konstantin Komarov 2026-11-19  1314  	if (err) {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1315  		/* Undo step 1. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1316  		goto undo1;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1317  	}
910013f7c7ba9f Konstantin Komarov 2022-10-07  1318  
910013f7c7ba9f Konstantin Komarov 2022-10-07  1319  	step = 2;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1320  	svcn = evcn1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1321  
e8b8e97f91b80f Kari Argillander   2021-08-03  1322  	/* Estimate next attribute. */
be310476e8868e Konstantin Komarov 2026-07-30  1323  	attr = ni_find_attr(ni, attr, &le, ATTR_DATA, ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1324  			    ni->file.ads.len, &svcn, &mi);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1325  
910013f7c7ba9f Konstantin Komarov 2022-10-07  1326  	if (!attr) {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1327  		/* Insert new attribute segment. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1328  		goto ins_ext;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1329  	}
910013f7c7ba9f Konstantin Komarov 2022-10-07  1330  
910013f7c7ba9f Konstantin Komarov 2022-10-07  1331  	/* Try to update existed attribute segment. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1332  	alloc = bytes_to_cluster(sbi, le64_to_cpu(attr_b->nres.alloc_size));
910013f7c7ba9f Konstantin Komarov 2022-10-07  1333  	evcn = le64_to_cpu(attr->nres.evcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1334  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1335  	if (end < next_svcn)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1336  		end = next_svcn;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1337  	while (end > evcn) {
e8b8e97f91b80f Kari Argillander   2021-08-03  1338  		/* Remove segment [svcn : evcn). */
78ab59fee07f22 Konstantin Komarov 2021-08-31  1339  		mi_remove_attr(NULL, mi, attr);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1340  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1341  		if (!al_remove_le(ni, le)) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1342  			err = -EINVAL;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1343  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1344  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1345  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1346  		if (evcn + 1 >= alloc) {
e8b8e97f91b80f Kari Argillander   2021-08-03  1347  			/* Last attribute segment. */
be71b5cba2e648 Konstantin Komarov 2021-08-13  1348  			evcn1 = evcn + 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1349  			goto ins_ext;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1350  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1351  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1352  		if (ni_load_mi(ni, le, &mi)) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1353  			attr = NULL;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1354  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1355  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1356  
be310476e8868e Konstantin Komarov 2026-07-30  1357  		attr = mi_find_attr(ni, mi, NULL, ATTR_DATA, ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1358  				    ni->file.ads.len, &le->id);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1359  		if (!attr) {
be71b5cba2e648 Konstantin Komarov 2021-08-13  1360  			err = -EINVAL;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1361  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1362  		}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1363  		svcn = le64_to_cpu(attr->nres.svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1364  		evcn = le64_to_cpu(attr->nres.evcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1365  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1366  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1367  	if (end < svcn)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1368  		end = svcn;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1369  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1370  	err = attr_load_runs(attr, ni, run, &end);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1371  	if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1372  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1373  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1374  	evcn1 = evcn + 1;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1375  	attr->nres.svcn = cpu_to_le64(next_svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1376  	err = mi_pack_runs(mi, attr, run, evcn1 - next_svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1377  	if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1378  		goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1379  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1380  	le->vcn = cpu_to_le64(next_svcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1381  	ni->attr_list.dirty = true;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1382  	mi->dirty = true;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1383  	next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1384  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1385  ins_ext:
be71b5cba2e648 Konstantin Komarov 2021-08-13  1386  	if (evcn1 > next_svcn) {
be310476e8868e Konstantin Komarov 2026-07-30  1387  		err = ni_insert_nonresident(ni, ATTR_DATA, ni->file.ads.name,
be310476e8868e Konstantin Komarov 2026-07-30  1388  					    ni->file.ads.len, run, next_svcn,
be310476e8868e Konstantin Komarov 2026-07-30  1389  					    evcn1 - next_svcn, attr_b->flags,
be310476e8868e Konstantin Komarov 2026-07-30  1390  					    &attr, &mi, NULL);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1391  		if (err)
be71b5cba2e648 Konstantin Komarov 2021-08-13  1392  			goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1393  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1394  ok:
be71b5cba2e648 Konstantin Komarov 2021-08-13  1395  	run_truncate_around(run, vcn);
be71b5cba2e648 Konstantin Komarov 2021-08-13  1396  out:
910013f7c7ba9f Konstantin Komarov 2022-10-07 @1397  	if (err && step > 1) {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1398  		/* Too complex to restore. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1399  		_ntfs_bad_inode(&ni->vfs_inode);
910013f7c7ba9f Konstantin Komarov 2022-10-07  1400  	}
be71b5cba2e648 Konstantin Komarov 2021-08-13  1401  
be71b5cba2e648 Konstantin Komarov 2021-08-13  1402  	return err;
910013f7c7ba9f Konstantin Komarov 2022-10-07  1403  
910013f7c7ba9f Konstantin Komarov 2022-10-07  1404  undo1:
910013f7c7ba9f Konstantin Komarov 2022-10-07  1405  	/* Undo step1. */
910013f7c7ba9f Konstantin Komarov 2022-10-07  1406  	attr_b->nres.total_size = cpu_to_le64(total_size0);
45ebf3c460d997 Konstantin Komarov 2026-11-19  1407  	inode_set_bytes(&ni->vfs_inode,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1408  			total_size0 + ((u64)run_len(&ni->file.run_da)
45ebf3c460d997 Konstantin Komarov 2026-11-19  1409  				       << cluster_bits));
910013f7c7ba9f Konstantin Komarov 2022-10-07  1410  
45ebf3c460d997 Konstantin Komarov 2026-11-19  1411  	if (run_deallocate_ex(sbi, run, vcn, alen, NULL, false,
45ebf3c460d997 Konstantin Komarov 2026-11-19  1412  			      &ni->file.run_da) ||
45ebf3c460d997 Konstantin Komarov 2026-11-19  1413  	    !run_add_entry(run, vcn, SPARSE_LCN, alen, false) ||
910013f7c7ba9f Konstantin Komarov 2022-10-07  1414  	    mi_pack_runs(mi, attr, run, max(end, evcn1) - svcn)) {
910013f7c7ba9f Konstantin Komarov 2022-10-07  1415  		_ntfs_bad_inode(&ni->vfs_inode);
910013f7c7ba9f Konstantin Komarov 2022-10-07  1416  	}
910013f7c7ba9f Konstantin Komarov 2022-10-07  1417  	goto out;
be71b5cba2e648 Konstantin Komarov 2021-08-13  1418  }
be71b5cba2e648 Konstantin Komarov 2021-08-13  1419  

:::::: The code at line 1397 was first introduced by commit
:::::: 910013f7c7ba9fb82ce33536c58212907ca05969 fs/ntfs3: Restore correct state after ENOSPC in attr_data_get_block

:::::: TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
:::::: CC: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
