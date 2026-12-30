Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620482;
	b=U4q7v0JAGM4XS9Si7W68nzQKevNcaUvoFTOH8AxZjMvUja6yGuVSpiEc6y1NWV3fyBvk
	 mnccXxKTHQmIDrHS1i3I9S61JT0bonpKKRSMm4m4qAM8zpMm+plzDoN0oQObu8E8BSIgh
	 gb5Gro1vPVBs3tO/yjVaSTAxVcxnLN3+l0Il8/8w8mh4K6gSH9pCuS3K4zniM8ifH+gUq
	 2L2uFauI+BHq184qZ6LBr9UxrSHATxc1K0T9HoLFotKMGOsshsvARzNxuedNY7tFFbfj9
	 rgxTp0Q+yuePurzm3gl8iDAjzfj7g02JTbQhne/zTl938Yd3T/z4BdliVn/fMah1yrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620482;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=0/QqydZseEspX1Q5IryZoB8obnwff06rn7PYKVW1yKg=;
	b=w8FaRtUjeTCL/TdCT13ULNt6kr0vQIO4EEgyjTHmVR7t6jWKsJjt6qfSo/M41w8JN3Ys
	 9PgQfaOULmjJYZBjUqJ0ZJckGlOD/6YZmyRjKJxTMwKnXzNwhiwq5NVxxnVBXS9qPpLeT
	 ClMRyXk0xOnde49TjG6vHCYoje8MkY3+dNsJBXFlG8m68AnlgwUERML7Feifu6l6yTwou
	 2DV3Yy7kJ+E/8Mpusifkm7glNrXBhRUBRCD0gPqGzrlQmxfHKJlDzMmpuun2lUDBSKnz3
	 njprusTL/izRHNy/mU1wMF0Q/id+72KRre9jvjM8p9g7rvs2c2eT6r7WxwvVga6S/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yogw+xp6;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29396606A31F
	for <linux-nilfs@vger.kernel.org>; Wed, 30 Dec 2026 08:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29396606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yogw+xp6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0/QqydZseEspX1Q5IryZoB8obnwff06rn7PYKVW1yKg=;
	b=yogw+xp6M7fvjo6jpmasa50vJS733c54NmT6moF3Opk0k9KtnLF9e7alj9DGFnYT9GGLkpjta
	1aCqj9pv+E2DKO3VpuNFhyWQft7XQQEHTFeTR0gkkiJqZ9c+4XOw7QnwXIoXVDr1W5bvjSttzZI
	Yp1Ia9DMgmRgpyJbvpxkDJM=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jzkDn736czpSvg;
	Wed, 30 Dec 2026 16:45:45 +0800 (CST)
Received: from dggpemr500013.china.huawei.com (unknown [7.185.36.37])
	by mail.maildlp.com (Postfix) with ESMTPS id A39154059B;
	Wed, 30 Dec 2026 16:47:50 +0800 (CST)
Received: from kwepemq500016.china.huawei.com (7.202.194.202) by
 dggpemr500013.china.huawei.com (7.185.36.37) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 16:47:50 +0800
Received: from [10.108.234.194] (10.108.234.194) by
 kwepemq500016.china.huawei.com (7.202.194.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 16:47:49 +0800
Message-ID: <81972e7a-7226-4d90-8892-7092de8ead7f@huawei.com>
Date: Wed, 30 Dec 2026 16:47:48 +0800
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] nilfs2: MAP_SHARED stores lost after msync()/fsync(), still
 in v7.4 and mainline
To: Viacheslav Dubeyko <slava@dubeyko.com>, Ryusuke Konishi
	<konishi.ryusuke@gmail.com>, Pierre Gronau ndaal.eu <pierre.gronau@ndaal.eu>
CC: <linux-nilfs@vger.kernel.org>
References: <8507802D-9D0E-478E-A925-7BE52BD75E5D@ndaal.eu>
 <CAKFNMo=iq4xtKO9CUwXPC0YWmnSJt7U+UF-NjiZFhB38cosyWQ@mail.gmail.com>
 <b5a7f0af-9e95-4330-a2be-153a43bd59db@huawei.com>
 <129eaf43679fb19d067110b6379c15e1bed5ed7d.camel@dubeyko.com>
Content-Language: en-US
From: "wangjianjian (C)" <wangjianjian3@huawei.com>
In-Reply-To: <129eaf43679fb19d067110b6379c15e1bed5ed7d.camel@dubeyko.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemq500016.china.huawei.com (7.202.194.202)


On 12/30/2026 4:04 AM, Viacheslav Dubeyko wrote:
> On Tue, 2026-12-29 at 20:44 +0800, wangjianjian (C) wrote:
>> Hi Pierre,
>>
>> As far as my understanding,  I think your analysis is right:
>>
>> 1.  mpage_read_folio() will try its best to use page read so that no
>> buffer heads attached and
>>
>> mark page as mappedtodisk.
>>
>> 2. For the lost particular page, the first page fault,
>> nilfs_page_mkwrite() takes mappedtodisk
>>
>> shortcut and set page to dirty. nilfs_dirty_folio() takes no buffer
>> head
>> path and set folio as dirty
>>
>> and add file to nilfs dirty list.
>>
>> 3. msync() will wakeup log writer and
>> nilfs_lookup_dirty_data_buffers()
>> will create buffer heads for
>>
>> folio if it doesn't have but don't set buffer head state correctly
>> per
>> folio's state.
>>
>> 4. If write the folio again, trigger the second page fault,
>> nilfs_page_mkwrite() still takes mappedtodisk
>>
>> path and set page to dirty. but at this time, nilfs_dirty_folio()
>> takes
>> the buffer head path and since buffer head's
>>
>> state is not right(!dirty and !mapped), then nr_dirty == 0, so this
>> file
>> won't add to dirty list, then the second mmap
>>
>> write lost.
> I agree with the analysis, and I can reproduce the issue. I wrote
> a test program following Pierre's description and ran it in a
> KASAN/lockdep VM on 204d9a62039b (the 7.5 merge window base):
>
>    one msync() in the middle            lost data in 3 of 3 runs
>    no msync() in the middle             lost data in 0 of 3 runs
>    ext4, one msync() in the middle      lost data in 0 of 2 runs
>
> The page cache is correct before the unmount. After the remount, the
> count is 50000, and the rest of the page that was being filled at
> the first msync() is missing, exactly as Pierre described.
>
> Only one small correction to step 3. create_empty_buffers() copies
> the dirty and uptodate state of the folio to the new buffers. So,
Yes. I miss that.
> the first store is written correctly. The problem is that the
> buffers are never mapped, because nothing in the nilfs2 log writer
> sets BH_Mapped. After the log write, they are clean and unmapped,
> and nilfs_dirty_folio() skips them on the next store. Also,
> mpage_read_folio() sets mappedtodisk only if the folio has no holes.
>
>> Since mpage_read_folio() will always set folio as mappedtodisk(if all
>> blocks are contiguous) and log writer always try
>>
>> to create buffer heads for folio, and consider the iomap conversion,
>> nilfs will finally convert to use it, I think we can just
>>
>> delete the mappedtodisk shortcut in nilfs_page_mkwrite():
>>
>> diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
>> index cce9bd98cc84..cffa7c8453a8 100644
>> --- a/fs/nilfs2/file.c
>> +++ b/fs/nilfs2/file.c
>> @@ -80,9 +80,6 @@ static vm_fault_t nilfs_page_mkwrite(struct
>> vm_fault *vmf)
>>           /*
>>            * check to see if the folio is mapped already (no holes)
>>            */
>> -       if (folio_test_mappedtodisk(folio))
>> -               goto mapped;
>> -
>>           head = folio_buffers(folio);
>>           if (head) {
>>                   int fully_mapped = 1;
>>
>> By this way, nilfs_page_mkwrite() can ensure folio has buffer heads
>> attached, although this may have some performance penalty.
> This change fixes the issue: no data was lost in 5 of 5 runs. But
> the performance penalty is not small. Every first write fault on a
> folio that was read by mpage_read_folio() now starts a transaction
> and goes through block_page_mkwrite() and nilfs_get_block() for every
> block. I measured one store per page into a 512 MiB file that was
> just read from disk (5 runs each, KASAN kernel, so the absolute
> numbers are high):
>
>    204d9a62039b                       222 - 224 ms
>    without the mappedtodisk shortcut  2558 - 2856 ms
>    with the change below              224 - 226 ms
>
> I think we don't need to remove the shortcut completely. The
> problem exists only if the folio already has buffers, and in this
> case nilfs_page_mkwrite() can simply check the buffers instead of
> the mappedtodisk flag. If the folio has no buffers,
> nilfs_dirty_folio() takes the path without buffer heads and
> handles it correctly. So, the shortcut can stay for this case:
>
> --- a/fs/nilfs2/file.c
> +++ b/fs/nilfs2/file.c
> @@ -78,11 +78,11 @@ static vm_fault_t nilfs_page_mkwrite(struct
> vm_fault *vmf)
>          }
>
>          /*
> -        * check to see if the folio is mapped already (no holes)
> +        * Check to see if the folio is mapped already (no holes).
> Check the
> +        * buffers if the folio has them, not the mappedtodisk flag:
> the log
> +        * writer attaches buffers that are not mapped to a folio read
> by
> +        * mpage_read_folio(), and nilfs_dirty_folio() skips such
> buffers.
>           */
> -       if (folio_test_mappedtodisk(folio))
> -               goto mapped;
> -
>          head = folio_buffers(folio);
>          if (head) {
>                  int fully_mapped = 1;
> @@ -99,6 +99,8 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault
> *vmf)
>                          folio_set_mappedtodisk(folio);
>                          goto mapped;
>                  }
> +       } else if (folio_test_mappedtodisk(folio)) {
> +               goto mapped;
>          }
>          folio_unlock(folio);
>
>
> A folio with unmapped buffers goes through block_page_mkwrite()
> once. nilfs_get_block() maps the buffers, block_page_mkwrite() makes
> them dirty, and nilfs_set_file_dirty() queues the inode. The log
> writer doesn't clear BH_Mapped, so the next faults on this folio
> take the fully mapped path, and nilfs_dirty_folio() marks the
> buffers dirty as it should. With this change, no data was lost in
> 5 of 5 runs, and the speed is the same as without the fix.
>
> I also ran xfstests -g quick on nilfs2 with this change. It fails the
> same 102 of 650 tests as 204d9a62039b without the change, so there
> are no new failures. KASAN and lockdep reported nothing.
>
>
> What do you think? If you agree, could you prepare the patch with
> this change? Pierre offered to test patches, so it would be good to
> have his Tested-by too.
Yes. This is better and I can submit a patch.
>
> Thanks,
> Slava.
