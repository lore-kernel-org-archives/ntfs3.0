Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169785;
	b=ya+v8Vy3DFUmcCU8fiInzP8H6dVl1h10ZXV41E5vC73pRn4QJ9KqQuzY1DcD7MFOCylX
	 G5h09Kn9TqRHU2qN1+W+JFfu24PZWFJZufXqtMJ7KsmTyaAsJbqtt3sofYiBSRk5UaNUZ
	 xQn4sCGrbaJiOJE2XeS/SopQyGFDYnhGvAVbtYrVGV+A9MUn6a5AfBwtY+kNQu321sNhH
	 hXAVcewfyMfFLvixw4lmJmJSz/N/qfeGKirmz09JKF6t31JKEQJJyTDQj1Gedm/H7XEVG
	 itlKSxrX82uVbrvK64e6t54VtxLU8Ouz3o6IEDTZFEYS+6eTGWQryZ1f17iMIORQsmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mLeV7xia0u8StJ3fTScG6RUbw9WyIXFK5K0FwlPhpjY=;
	b=5CAvMOoM4h2oCaT6zG9xLgbEsSe5yDgRIf6KKPSnHj1OoHzf4szI24r9DG0q0Wz6C0WQ
	 4UhoZTrFkIo+cgHjjoTIwejjAcjyGqfOEuW3mwBey5K9q4/XLLy6IWR1Mr3AVOXF0Ce5v
	 awOte6BFRyYdCn9GTcBoeXgHP5aMClkRH6bpMAu/Z/BjWU/1eWbhKnAdKqY91nZcOl5lt
	 0saQuC1gVhbmMXfds7/cNaHD9SUhGh9CBYWQ/QeCWqIcXA3WtgiXHtsbnHS0l4vAcARjR
	 ogi44idiXyxFqdKNpYueCLVUp4Hi1eEXbQipbuuAIeeXDc7kozjBcqhyMh5QZmbDd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ALAHibDb;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E305606A31A;
	Fri, 25 Dec 2026 03:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E305606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ALAHibDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798169785; x=1829705785;
  h=date:from:to:cc:subject:message-id;
  bh=mLeV7xia0u8StJ3fTScG6RUbw9WyIXFK5K0FwlPhpjY=;
  b=ALAHibDb3xq9z3smGK0Hs1/EAJ1yJ5cYdUx4lL8VBwefBjuuGhrRZC51
   MI/bvWbjFgiObTKUMCE4xZ10KO+agZEQOJ0Ai0RTvODL4lrtLop1s3PBm
   5hYiFgmCEN800HwgrRfP4UqWoOQEB3JgSOjv8IMOrkVUwgn2H9BMBLOf7
   AoBmJohyYwdEQA+ZuG/R/XCBSydF7GkAplStAANhxWRe+gPtoVd/w5uyE
   M4v3Y1fAHnFUZLwjubqoJ7vJXWNzAo0Z8x6Mhx4n5UcCGcDeeCX8sTZ4D
   uYNopaTA5KS7EaQYbA7yr7qlusQcR/cWZPWZTUYdcMhfuKTn6tlJaKCOk
   A==;
X-CSE-ConnectionGUID: mBXgd8JSQVmObKkSBrGQbw==
X-CSE-MsgGUID: HZsBWwvSQIWWEUQPUFjX9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7204386"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7204386"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 19:36:24 -0800
X-CSE-ConnectionGUID: aEPASeX/QMi2++qv0PQRcw==
X-CSE-MsgGUID: XGBqCo88RQ6X0eGKiyJjMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="11239397"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 19:36:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgw6O-000000002A7-0Z1l;
	Fri, 25 Dec 2026 03:36:20 +0000
Date: Fri, 25 Dec 2026 04:36:19 +0100
From: kernel test robot <lkp@intel.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: oe-kbuild-all@lists.linux.dev, ntfs3@lists.linux.dev
Subject: [paragon-software-group-ntfs3:master 42/43]
 fs/ntfs3/attrib.c:435:28: sparse: sparse: cast from restricted __le32
Message-ID: <20261225043336.4bbfUMGu-lkp@intel.com>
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
config: x86_64-randconfig-2302-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225043336.4bbfUMGu-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225043336.4bbfUMGu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225043336.4bbfUMGu-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/ntfs3/attrib.c:435:28: sparse: sparse: cast to restricted __le64
>> fs/ntfs3/attrib.c:435:28: sparse: sparse: cast from restricted __le32

vim +435 fs/ntfs3/attrib.c

   379	
   380	/*
   381	 * attr_set_size_ex - Change the size of attribute.
   382	 *
   383	 * Extend:
   384	 *   - Sparse/compressed: No allocated clusters.
   385	 *   - Normal: Append new clusters.
   386	 * Shrink:
   387	 *   - No deallocate if @keep_alloc is set.
   388	 */
   389	int attr_set_size_ex(struct ntfs_inode *ni, enum ATTR_TYPE type,
   390			     const __le16 *name, u8 name_len, struct runs_tree *run,
   391			     u64 new_size, const u64 *new_valid, bool keep_alloc,
   392			     struct ATTRIB **ret, bool use_da)
   393	{
   394		int err = 0;
   395		struct ntfs_inode *nb = ni->base;
   396		struct ntfs_sb_info *sbi = ni->mi.sbi;
   397		u8 cluster_bits = sbi->cluster_bits;
   398		bool is_mft = ni->mi.rno == MFT_REC_MFT && type == ATTR_DATA &&
   399			      !name_len;
   400		u64 old_valid, old_size, old_alloc, new_alloc_tmp;
   401		u64 new_alloc = 0;
   402		__le64 t64;
   403		struct ATTRIB *attr = NULL, *attr_b;
   404		struct ATTR_LIST_ENTRY *le, *le_b;
   405		struct mft_inode *mi, *mi_b;
   406		CLST alen, vcn, lcn, new_alen, old_alen, svcn, evcn;
   407		CLST next_svcn, done = 0;
   408		bool is_ext = false, is_bad = false;
   409		bool dirty = false;
   410		struct runs_tree *run_da = !is_mft && sbi->options->delalloc &&
   411							   !ni->disable_delalloc &&
   412							   run == &ni->file.run ?
   413						   &ni->file.run_da :
   414						   NULL;
   415		u32 align;
   416		struct MFT_REC *rec;
   417	
   418	again:
   419		alen = 0;
   420		le_b = NULL;
   421		attr_b = ni_find_attr(ni, NULL, &le_b, type, name, name_len, NULL,
   422				      &mi_b);
   423		if (!attr_b) {
   424			err = -ENOENT;
   425			goto bad_inode;
   426		}
   427	
   428		trace_ntfs3_attr_set_size_ex(
   429			&ni->vfs_inode, le32_to_cpu(type),
   430			attr_b->non_res ? le64_to_cpu(attr_b->nres.data_size) :
   431					  le32_to_cpu(attr_b->res.data_size),
   432			new_size, keep_alloc, use_da);
   433	
   434		if (!attr_b->non_res) {
 > 435			old_size = le64_to_cpu(attr_b->res.data_size);
   436			err = attr_set_size_res(ni, attr_b, le_b, mi_b, new_size, run,
   437						&attr_b);
   438			if (err)
   439				return err;
   440	
   441			/* Return if file is still resident. */
   442			if (!attr_b->non_res) {
   443				dirty = true;
   444				goto ok1;
   445			}
   446	
   447			/* Layout of records may be changed, so do a full search. */
   448			/* set original size to restore is error. */
   449			attr_b->nres.data_size = cpu_to_le64(old_size);
   450			goto again;
   451		}
   452	
   453		is_ext = is_attr_ext(attr_b);
   454		align = sbi->cluster_size;
   455		if (is_ext) {
   456			align <<= attr_b->nres.c_unit;
   457		}
   458	
   459		old_valid = le64_to_cpu(attr_b->nres.valid_size);
   460		old_size = le64_to_cpu(attr_b->nres.data_size);
   461		old_alloc = le64_to_cpu(attr_b->nres.alloc_size);
   462	
   463	again_1:
   464		old_alen = old_alloc >> cluster_bits;
   465	
   466		if (use_da) {
   467			/* Request to allocate all delayed clusters. */
   468			vcn = run_len(run_da);
   469			if (!vcn) {
   470				/* No delayed clusters. Update size and exit. */
   471				t64 = cpu_to_le64(new_size);
   472				if (attr_b->nres.data_size != t64) {
   473					attr_b->nres.data_size = t64;
   474					mi_b->dirty = dirty = true;
   475				}
   476				goto ok;
   477			}
   478			new_alen = old_alen + vcn;
   479			new_alloc = (u64)new_alen << cluster_bits;
   480		} else {
   481			new_alloc = (new_size + align - 1) & ~(u64)(align - 1);
   482			new_alen = new_alloc >> cluster_bits;
   483	
   484			if (keep_alloc && new_size < old_size) {
   485				t64 = cpu_to_le64(new_size);
   486				if (t64 != attr_b->nres.data_size) {
   487					attr_b->nres.data_size = t64;
   488					mi_b->dirty = dirty = true;
   489				}
   490				goto ok;
   491			}
   492	
   493			if (run_da && !is_ext) {
   494				/* Check if required operation deals with delay allocated. */
   495				if (new_alen >
   496				    (vcn = old_alen + run_len(&ni->file.run_da))) {
   497					/* Resize up normal file. Append new delayed clusters. */
   498					/* Allocate all clusters. */
   499					err = attr_allocate_clusters(
   500						sbi, NULL, run_da, vcn, 0,
   501						new_alen - vcn, ALLOCATE_ADD_DA, &alen,
   502						0, NULL, NULL);
   503					if (err)
   504						goto out;
   505					goto ok1;
   506				}
   507	
   508				if (!keep_alloc && run_da->count &&
   509				    new_alen <
   510					    (vcn = run_get_max_vcn(&ni->file.run_da))) {
   511					/* Shrink delayed clusters in normal file. */
   512					if (!run_remove_range(run_da, new_alen,
   513							      vcn - new_alen, &alen)) {
   514						err = -ENOMEM;
   515						goto out;
   516					}
   517	
   518					ntfs_sub_da(sbi, alen);
   519				}
   520			}
   521		}
   522	
   523		vcn = old_alen - 1;
   524	
   525		svcn = le64_to_cpu(attr_b->nres.svcn);
   526		evcn = le64_to_cpu(attr_b->nres.evcn);
   527	
   528		if (svcn <= vcn && vcn <= evcn) {
   529			attr = attr_b;
   530			le = le_b;
   531			mi = mi_b;
   532		} else if (!le_b) {
   533			err = -EINVAL;
   534			goto bad_inode;
   535		} else {
   536			le = le_b;
   537			attr = ni_find_attr(ni, attr_b, &le, type, name, name_len, &vcn,
   538					    &mi);
   539			if (!attr) {
   540				err = -EINVAL;
   541				goto bad_inode;
   542			}
   543	
   544	next_le_1:
   545			if (!attr->non_res) {
   546				err = -EIO;
   547				goto out;
   548			}
   549			svcn = le64_to_cpu(attr->nres.svcn);
   550			evcn = le64_to_cpu(attr->nres.evcn);
   551		}
   552		/*
   553		 * Here we have:
   554		 * attr,mi,le - last attribute segment (containing 'vcn').
   555		 * attr_b,mi_b,le_b - base (primary) attribute segment.
   556		 */
   557	next_le:
   558		rec = mi->mrec;
   559		err = attr_load_runs(attr, ni, run, NULL);
   560		if (err)
   561			goto out;
   562	
   563		if (new_alen > old_alen || new_size > old_size) {
   564			CLST to_allocate;
   565	
   566			if (new_alloc <= old_alloc) {
   567				attr_b->nres.data_size = cpu_to_le64(new_size);
   568				mi_b->dirty = dirty = true;
   569				goto ok;
   570			}
   571	
   572			/*
   573			 * Add clusters. In simple case we have to:
   574			 *  - allocate space (vcn, lcn, len)
   575			 *  - update packed run in 'mi'
   576			 *  - update attr->nres.evcn
   577			 *  - update attr_b->nres.data_size/attr_b->nres.alloc_size
   578			 */
   579			to_allocate = new_alen - old_alen;
   580	add_alloc_in_same_attr_seg:
   581			lcn = 0;
   582			if (!is_mft && !is_ext && !done) {
   583				/* Get the last LCN to allocate from. */
   584				if (old_alen &&
   585				    !run_lookup_entry(run, vcn, &lcn, NULL, NULL)) {
   586					lcn = SPARSE_LCN;
   587				}
   588	
   589				if (lcn == SPARSE_LCN)
   590					lcn = 0;
   591				else if (lcn)
   592					lcn += 1;
   593	
   594				if (to_allocate > wnd_zeroes(&sbi->used.bitmap)) {
   595					err = -ENOSPC;
   596					goto out;
   597				}
   598			}
   599	
   600			vcn = old_alen;
   601	
   602			if (is_ext) {
   603				if (!run_add_entry(run, vcn, SPARSE_LCN, to_allocate,
   604						   false)) {
   605					err = -ENOMEM;
   606					goto out;
   607				}
   608				alen = to_allocate;
   609			} else {
   610				size_t fr = 1;
   611				enum ALLOCATE_OPT opt;
   612	
   613				if (is_mft) {
   614					/*Allocate one fragment for MFT (fr==1). */
   615					opt = ALLOCATE_MFT;
   616				} else {
   617					/*
   618					 * Do not allocate a lot of fragments.
   619					 * Limit the number of fragments by free space in record.
   620					 * ~3 bytes per fragment.
   621					 */
   622					fr += (sbi->record_size -
   623					       le32_to_cpu(rec->used) + 8) /
   624					      3;
   625					opt = use_da ? ALLOCATE_USE_DA : ALLOCATE_DEF;
   626				}
   627	
   628				err = attr_allocate_clusters(sbi, run, run_da, vcn, lcn,
   629							     to_allocate, opt, &alen,
   630							     fr, NULL, NULL);
   631				if (err)
   632					goto out;
   633			}
   634	
   635			done += alen;
   636			vcn += alen;
   637			if (to_allocate > alen)
   638				to_allocate -= alen;
   639			else
   640				to_allocate = 0;
   641	
   642	pack_runs:
   643			err = mi_pack_runs(mi, attr, run, vcn - svcn);
   644			if (err)
   645				goto undo_1;
   646	
   647			next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
   648			new_alloc_tmp = (u64)next_svcn << cluster_bits;
   649			attr_b->nres.alloc_size = cpu_to_le64(new_alloc_tmp);
   650			mi_b->dirty = dirty = true;
   651	
   652			if (next_svcn >= vcn && !to_allocate) {
   653				/* Normal way. Update attribute and exit. */
   654				attr_b->nres.data_size = cpu_to_le64(new_size);
   655				goto ok;
   656			}
   657	
   658			/* At least two MFT to avoid recursive loop. */
   659			if (is_mft && next_svcn == vcn &&
   660			    ((u64)done << sbi->cluster_bits) >= 2 * sbi->record_size) {
   661				new_size = new_alloc_tmp;
   662				attr_b->nres.data_size = attr_b->nres.alloc_size;
   663				goto ok;
   664			}
   665	
   666			if (le32_to_cpu(rec->used) < sbi->record_size) {
   667				old_alen = next_svcn;
   668				evcn = old_alen - 1;
   669				goto add_alloc_in_same_attr_seg;
   670			}
   671	
   672			attr_b->nres.data_size = attr_b->nres.alloc_size;
   673			if (new_alloc_tmp < old_valid)
   674				attr_b->nres.valid_size = attr_b->nres.data_size;
   675	
   676			if (type == ATTR_LIST) {
   677				err = ni_expand_list(ni);
   678				if (err)
   679					goto undo_2;
   680				if (next_svcn < vcn)
   681					goto pack_runs;
   682	
   683				/* Layout of records is changed. */
   684				goto again;
   685			}
   686	
   687			if (!nb->attr_list.size) {
   688				err = ni_create_attr_list(nb);
   689				/* In case of error layout of records is not changed. */
   690				if (err)
   691					goto undo_2;
   692				/* Layout of records is changed. */
   693			}
   694	
   695			if (next_svcn >= vcn) {
   696				/* This is MFT data, repeat. */
   697				goto again;
   698			}
   699	
   700			/* Insert new attribute segment. */
   701			err = ni_insert_nonresident(ni, type, name, name_len, run,
   702						    next_svcn, vcn - next_svcn,
   703						    attr_b->flags, &attr, &mi, NULL);
   704	
   705			/*
   706			 * Layout of records maybe changed.
   707			 * Find base attribute to update.
   708			 */
   709			le_b = NULL;
   710			attr_b = ni_find_attr(ni, NULL, &le_b, type, name, name_len,
   711					      NULL, &mi_b);
   712			if (!attr_b) {
   713				err = -EINVAL;
   714				goto bad_inode;
   715			}
   716	
   717			if (err) {
   718				/* ni_insert_nonresident failed. */
   719				attr = NULL;
   720				goto undo_2;
   721			}
   722	
   723			/* keep runs for $MFT::$ATTR_DATA and $MFT::$ATTR_BITMAP. */
   724			if (ni->mi.rno != MFT_REC_MFT)
   725				run_truncate_head(run, evcn + 1);
   726	
   727			svcn = le64_to_cpu(attr->nres.svcn);
   728			evcn = le64_to_cpu(attr->nres.evcn);
   729	
   730			/*
   731			 * Attribute is in consistency state.
   732			 * Save this point to restore to if next steps fail.
   733			 */
   734			old_valid = old_size = old_alloc = (u64)vcn << cluster_bits;
   735			attr_b->nres.valid_size = attr_b->nres.data_size =
   736				attr_b->nres.alloc_size = cpu_to_le64(old_size);
   737			mi_b->dirty = dirty = true;
   738			goto again_1;
   739		}
   740	
   741		if (new_size < old_size || (new_alloc != old_alloc && !keep_alloc)) {
   742			/*
   743			 * Truncate clusters. In simple case we have to:
   744			 *  - update packed run in 'mi'
   745			 *  - update attr->nres.evcn
   746			 *  - update attr_b->nres.data_size/attr_b->nres.alloc_size
   747			 *  - mark and trim clusters as free (vcn, lcn, len)
   748			 */
   749			CLST dlen = 0;
   750	
   751			vcn = max(svcn, new_alen);
   752			new_alloc_tmp = (u64)vcn << cluster_bits;
   753	
   754			if (vcn > svcn) {
   755				err = mi_pack_runs(mi, attr, run, vcn - svcn);
   756				if (err)
   757					goto out;
   758			} else if (le && le->vcn) {
   759				u16 le_sz = le16_to_cpu(le->size);
   760	
   761				/*
   762				 * List entries for one attribute are expected to have
   763				 * the same size. Validate the on-disk size before using
   764				 * it to step back.
   765				 */
   766				if (le_sz > PtrOffset(ni->attr_list.le, le)) {
   767					err = -EINVAL;
   768					goto bad_inode;
   769				}
   770	
   771				mi_remove_attr(NULL, mi, attr);
   772	
   773				if (!al_remove_le(ni, le)) {
   774					err = -EINVAL;
   775					goto bad_inode;
   776				}
   777	
   778				le = (struct ATTR_LIST_ENTRY *)((u8 *)le - le_sz);
   779			} else {
   780				attr->nres.evcn = cpu_to_le64((u64)vcn - 1);
   781				mi->dirty = true;
   782			}
   783	
   784			attr_b->nres.alloc_size = cpu_to_le64(new_alloc_tmp);
   785	
   786			if (vcn == new_alen) {
   787				attr_b->nres.data_size = cpu_to_le64(new_size);
   788				if (new_size < old_valid)
   789					attr_b->nres.valid_size =
   790						attr_b->nres.data_size;
   791			} else {
   792				if (new_alloc_tmp <=
   793				    le64_to_cpu(attr_b->nres.data_size))
   794					attr_b->nres.data_size =
   795						attr_b->nres.alloc_size;
   796				if (new_alloc_tmp <
   797				    le64_to_cpu(attr_b->nres.valid_size))
   798					attr_b->nres.valid_size =
   799						attr_b->nres.alloc_size;
   800			}
   801			mi_b->dirty = dirty = true;
   802	
   803			/* true means 'trim' deallocated space. */
   804			err = run_deallocate_ex(sbi, run, vcn, evcn - vcn + 1, &dlen,
   805						true, run_da);
   806			if (err)
   807				goto out;
   808	
   809			if (is_ext) {
   810				/* dlen - really deallocated clusters. */
   811				le64_sub_cpu(&attr_b->nres.total_size,
   812					     (u64)dlen << cluster_bits);
   813			}
   814	
   815			run_truncate(run, vcn);
   816	
   817			if (new_alloc_tmp <= new_alloc)
   818				goto ok;
   819	
   820			old_size = new_alloc_tmp;
   821			vcn = svcn - 1;
   822	
   823			if (le == le_b) {
   824				attr = attr_b;
   825				mi = mi_b;
   826				evcn = svcn - 1;
   827				svcn = 0;
   828				goto next_le;
   829			}
   830	
   831			if (le->type != type || le->name_len != name_len ||
   832			    memcmp(le_name(le), name, name_len * sizeof(short))) {
   833				err = -EINVAL;
   834				goto bad_inode;
   835			}
   836	
   837			err = ni_load_mi(ni, le, &mi);
   838			if (err)
   839				goto out;
   840	
   841			attr = mi_find_attr(ni, mi, NULL, type, name, name_len,
   842					    &le->id);
   843			if (!attr) {
   844				err = -EINVAL;
   845				goto bad_inode;
   846			}
   847			goto next_le_1;
   848		}
   849	
   850	ok:
   851		if (new_valid) {
   852			t64 = cpu_to_le64(min(*new_valid, new_size));
   853	
   854			if (attr_b->nres.valid_size != t64) {
   855				attr_b->nres.valid_size = t64;
   856				mi_b->dirty = true;
   857			}
   858		}
   859	
   860	ok1:
   861		if (ret)
   862			*ret = attr_b;
   863	
   864		if (type == ATTR_DATA || (type == ATTR_ALLOC && name == I30_NAME)) {
   865			/* Update inode_set_bytes. */
   866			new_alloc =
   867				!attr_b->non_res ?
   868					0 :
   869					le64_to_cpu(is_ext ? attr_b->nres.total_size :
   870							     attr_b->nres.alloc_size);
   871			if (type == ATTR_DATA)
   872				new_alloc += (u64)run_len(&ni->file.run_da)
   873					     << cluster_bits;
   874	
   875			if (inode_get_bytes(&ni->vfs_inode) != new_alloc) {
   876				inode_set_bytes(&ni->vfs_inode, new_alloc);
   877				dirty = true;
   878			}
   879	
   880			i_size_write(&ni->vfs_inode, new_size);
   881	
   882			/* Don't forget to update duplicate information in parent. */
   883			if (dirty) {
   884				ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
   885				mark_inode_dirty(&ni->vfs_inode);
   886			}
   887		}
   888	
   889		return 0;
   890	
   891	undo_2:
   892		vcn -= alen;
   893		attr_b->nres.data_size = cpu_to_le64(old_size);
   894		attr_b->nres.valid_size = cpu_to_le64(old_valid);
   895		attr_b->nres.alloc_size = cpu_to_le64(old_alloc);
   896	
   897		/* Restore 'attr' and 'mi'. */
   898		if (attr)
   899			goto restore_run;
   900	
   901		if (le64_to_cpu(attr_b->nres.svcn) <= svcn &&
   902		    svcn <= le64_to_cpu(attr_b->nres.evcn)) {
   903			attr = attr_b;
   904			le = le_b;
   905			mi = mi_b;
   906		} else if (!le_b) {
   907			err = -EINVAL;
   908			goto bad_inode;
   909		} else {
   910			le = le_b;
   911			attr = ni_find_attr(ni, attr_b, &le, type, name, name_len,
   912					    &svcn, &mi);
   913			if (!attr)
   914				goto bad_inode;
   915		}
   916	
   917	restore_run:
   918		if (mi_pack_runs(mi, attr, run, evcn - svcn + 1))
   919			is_bad = true;
   920	
   921	undo_1:
   922		run_deallocate_ex(sbi, run, vcn, alen, NULL, false, run_da);
   923	
   924		run_truncate(run, vcn);
   925	out:
   926		if (is_bad) {
   927	bad_inode:
   928			_ntfs_bad_inode(&ni->vfs_inode);
   929		}
   930		return err;
   931	}
   932	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
