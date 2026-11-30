Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796083121;
	b=HDSxSnfA6ogqmR6EIkMl2jbnHKmy4XJF/13oJLfRUJnBkvRXssJuo8lrN36EhfOamWpO
	 PYz/Yhr2RX4KmPVo4fFv88mGuGd7Sb3gpnoOgHdiaSsfu/X4WOqQ0SUfCY+421Jk5UCMR
	 IvPjC5oJF3rVbPw+ouXsEv+6QQ3ID83V17AGMb6NeMxYgse/rzwSzopG1nirM1w2JYnG0
	 tx6MpzRjx8ORGAl36rvcVRWUZF26Kpw213QEzEf1quPLys580eKbyY5TOfewx54Qz1IXg
	 E661ZMnXjxaWCzXOj+eEMfjbio/9lUKDohp7ulp9/oJd1zARdmewjs2JHtosc1F9atw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083121;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OWj9HKR15JAPoQjL5mv0DQ0RSdBg5qZj+OaS0KWOyS8=;
	b=0F9PvQAsoEPHA9l7bFmJrpp0uIRrmsol/Eya2/mjndChN0syzqSylv97ldnAQFUOU7Wy
	 z/2IpKkAFSA4G80xD5+tgP1UXwhIVf2eNH2ZPDRFFD5l8MvH1M5A49p86YyoJkOT9h1ww
	 /zl9bgX9Tn+/xSHl0O3Xqh1+ejMCsijN3piV5sgmt8xrjuMCHr4eaM7A7ZZP6olYpxtt1
	 dtxZqdBOFk0Zskvt4PmQL4/XpxtGb25ut13LDT2/SjzIRPeA9TL32lqVnKzf9XpO28xKY
	 AUGjFH03YHiLO5JCNiDHhj4DAMjMNNxkr6d1UbtL1qnIXz+DhOTVQs5i43fXCI3Ha3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=XTHTX5Qu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.143
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11022143.outbound.protection.outlook.com [40.107.209.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF503606A31A;
	Mon, 30 Nov 2026 23:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF503606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=XTHTX5Qu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LYIlC5ZJ0eNJgWqy+K1+onq7uF7d+tQtVDjt+nB34hL/AJh4FX18JvVNXovrwU/FtzAkQsBKsPjYsyp851ibmPPAEOfvAIbW9APax9Yzf5auYmPcIXt7T1gebO2boN1tZcF5RFtW3bI1XeeLIJMpK9TnrNdyBmFjsL3n1F6kKvR3BWDiHVNywOUtaOCA4sodkWTsUZ60CmrAx7aQBwzK7TbddaN0AlyQEAdKQFQInz7hcpuGL8ltuXPBJlKsZBc3hajDMA8t5t+tvvXYHftPkeadFHkSL2V+0lKZJPUsB+cxJYJSGxTb2yuOBC8Ps2hhlMGadWzm3hRwAZVTggjR8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=OWj9HKR15JAPoQjL5mv0DQ0RSdBg5qZj+OaS0KWOyS8=;
 b=TcN4SH42FO8rnGkEekicY/4HJXnwQaA3T1+TdLRDVMJljTehtdBHtkshL5i32naD7ypkIl3NX54F5NQmF5QXqsahx9RJqyoc/dx0owN2lqCd+AUQ8za44aNRZgW5+5b87pNJASCdviLEdkTm1mM7Ehjxjj9GMQ0V/4BMaaEi0w7lY/pJ1eXfjP3bafrgGl6DBG2TDUUg85pd98bACfY8p4BH9+RwDp7fg98VpaVqA5c5nR2lGwt8ZsFXnO701oMYgRQ1CU+zbNdwT5mnNgyZF+zRkJksJo3+GamzONVT8d/NhTGxtiv9OtoQP4nCj0+u4D7Afu3Y18mLDFI374T7bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OWj9HKR15JAPoQjL5mv0DQ0RSdBg5qZj+OaS0KWOyS8=;
 b=XTHTX5QuGENa0eK52PIF8LjMEEPe+63bP2JgzO7sRGRJI7q1iVv9SBYnrA0DE+rU1BTwx0i4qUayeops0RwMH/q3vHFtv80tpKly/9V+saqVnj0VEJgKDznMXrq/e7///1RQ62MeaNYyyqvlTUS3ZGwG+Yq8h1T8gRBHhbC2rfE=
Received: from DM6PR05MB4137.namprd05.prod.outlook.com (2603:10b6:5:81::28) by
 BY3PR05MB8305.namprd05.prod.outlook.com (2603:10b6:a03:3b4::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.4; Mon, 30 Nov
 2026 23:58:38 +0000
Received: from DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b]) by DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:58:37 +0000
From: "Ravindran, Binoy" <binoy@vt.edu>
To: Joe Lawrence <joe.lawrence@redhat.com>
CC: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Song Liu <song@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"live-patching@vger.kernel.org" <live-patching@vger.kernel.org>
Subject: Re: [PATCH] objtool/klp: Copy constant pool entries for local labels
Thread-Topic: [PATCH] objtool/klp: Copy constant pool entries for local labels
Thread-Index: AQHdfteBvy/M+BjVTUeghFvf8tWCnrdHEjAAgAA8COE=
Date: Mon, 30 Nov 2026 23:58:37 +0000
Message-ID:
 <DM6PR05MB4137A4BDFC6FF18B754F4CEFD14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
References: <20261127-objtool-klp-cst-v1-1-dc19b08c8676@vt.edu>
 <aw3aCsf3Nyoljtmt@redhat.com>
In-Reply-To: <aw3aCsf3Nyoljtmt@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR05MB4137:EE_|BY3PR05MB8305:EE_
x-ms-office365-filtering-correlation-id: 41f125fd-1ab5-402b-be77-08df4f3dd9d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|10070799003|23010399003|376014|786006|366016|18002099003|6133799003|22082099003|56012099006|261026140227099003|11063799006|261026121527099003|261021121427099003|261022113327099003|261102123227099003|261022105027099003|261028144727099003|4143699003|261009223027099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 9O1B6qa5bOmlPT65K7IlyLoHMVEniy922HXg65c5gtDsf7ZfLvoqJbL/JV+8bBF8Unozxx+5VCSkkxJS8bjlCtHsouSfsTIbtnQrG+P25G5e2ap8VaLBhrxeTUeEhj8xk5+ecExEOX3U8W/QJl2DIXWtVk6fCRpYv20iLHht4Z0b29zctLqBjY/9KGZWI511Zqmm/O5D9THwSAkSlxSKRjbYpOVAsiq/DT8pnroa/BN888PrziojMAQAUblKcRVqW8yeYVT5EGaX9T5tA7bhrKfyux/Hf5TUJ0xZmU5n42Emaol9RV81RrKwRq7fMlNoABoaj7sZnQ1K90vMbEhDLpzkXWzp6PBCkzWwq17w0kO8s7eA+S0meF/K4F9zg2vO7cE3Uy8y7noGf3vRfwZfI9XPj2qXxObC9CottxopKxnoNrO4K5dDQ1d01uPxsM2n9cgORjtj85oTyCdJqbqWIHPJEE1r18GxNfPTL7gWbzONg1r27FHBCmH/AtumFZuczAkvJBZ+79U/W8OWQY1dK7sQ1Qp7Koy8BqieD4kq5+4NeztPuG44Jd9O18y9k9J4PbTGBco4DNh0SJLfMLxyTYEoU3KMRQlLsQZPQ1a4NBJ/GnA9kDuCfUnWOf586A+U4HI722KIXK0z4k1nnhU0Z8x8TkNYaoswjWLXY3z5+RR1bffNy4T7cpdSEEZQtVuS
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR05MB4137.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(786006)(366016)(18002099003)(6133799003)(22082099003)(56012099006)(261026140227099003)(11063799006)(261026121527099003)(261021121427099003)(261022113327099003)(261102123227099003)(261022105027099003)(261028144727099003)(4143699003)(261009223027099003)(261022075727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?XXOcr0F7/1G40KQ26NAcI31dJvzke6aQdHlqfKDfRAvZKrYKXe0mcN/n4W?=
 =?iso-8859-1?Q?OQebhMnrJ0sZfr96G4PDrtiGIPtraCMuOJoL7CXafF+WgWsza7KA5ddJQk?=
 =?iso-8859-1?Q?Yb1SWegfg8iwMFSorXn6GHEZn2+2kY3Hj38IQqUAVG8qEfPowS9VFmiZYy?=
 =?iso-8859-1?Q?gIn+mFdRuRM4/1YUigLIX5cT7nHPTsrsbV4Guqqhp0UiIfoVlcnwcL19SW?=
 =?iso-8859-1?Q?1FAk9TUvDoLHo6loXPoHG5FZEZHoOY1wv6aZwAk7e8LyLRKK//ANRtOHlJ?=
 =?iso-8859-1?Q?sHWZaGJLGXlEXCHNsDUP5KWbek1s3ydX3lk6CzNZR/oM3H+fssHSFvZn0R?=
 =?iso-8859-1?Q?fOoMLPYtPy5L80JXz/H1X0s/Uj/GHYS/vg9iHR/9sT5Rcvx19N95bdsdAM?=
 =?iso-8859-1?Q?25LDgB+GBkyEs3eQhyTpOZfmCipQl93ugdXHDTB/MEylwEb8z5RXTW+RIK?=
 =?iso-8859-1?Q?Rir33z0usXkLNPekruX5jI4cP7Xfmz1yu7r9qAQVS00cJTGqe2y3foSLrm?=
 =?iso-8859-1?Q?5hK3Yrw60KCDix5id8Imm/FXIablMpw3tXectW42AwzkqAKVseknC3jbW8?=
 =?iso-8859-1?Q?53kbIqCB9blu59WSTBnDOSQc3U0JoNYMkudiNv7Mr7c0nC+O1EyXV81d3I?=
 =?iso-8859-1?Q?vbhH49NsbhFUbf9t9dj+LRHgfDaoqgh/YmzA6O5jRjjIH/8YdLJFt+eBWC?=
 =?iso-8859-1?Q?D9DINFPADvmSaTUel+aea4G1xF6VuIsWOugP4z/OxHhPBZ6kBzKBnh320l?=
 =?iso-8859-1?Q?NhwRKdlXxlG1EftuUSYTc22Y6ma8Ins7WXU5GSiiLRz6OpUbC4cNY0q7tC?=
 =?iso-8859-1?Q?Oam9NyV9wuAg/Nsggmf742mRd9woZ9zCwlS8lY4bkHdJW7DkSy1rDriu45?=
 =?iso-8859-1?Q?mBpR5rFZwopPz2+mWQsL8GtbSvaZvCAfK6Qk/atJmjNJQV00nU9tcvUaMZ?=
 =?iso-8859-1?Q?I44GI0Rhp4NWtZc/m/O9k6Z1VJ25g48T2pPOMGmGmrVPB7GbaZ2+li8WLl?=
 =?iso-8859-1?Q?bcMP4rs3jZBX/7RZlhRj8s+t9Bp6tNTNc6NZO7l686m3ZM2Y3O0JHfvYGf?=
 =?iso-8859-1?Q?mPe1QuVzxaZkmO4FK3W16h+YEbfdz2fxluPrhnHfW/n3MBRSeQ0Cv/490+?=
 =?iso-8859-1?Q?DoL9I3Kcl7Wl2WsiIg7eqjr+5awSC8Tl0jpb1pxXyr27Yl5+HslYRJpXE3?=
 =?iso-8859-1?Q?sLIaWSWvZS5RS7f4lFOiEM/RMi6xWcRwg3/1znJ+YiST/yvUZZ6Th6A1i6?=
 =?iso-8859-1?Q?Rk6nig2GMgrV2TT36WOjBNtph/y5/Zk0bEqCiAgwtpKc6CvJtFfPRFadLU?=
 =?iso-8859-1?Q?Pq8plEcBsE04LrjbNzXiqj7vI2O20CPoA/wHRymGlsrwkfaShX85OkjbKk?=
 =?iso-8859-1?Q?iEEOQK9K2i0j5bOF5Qb5L/gF64P7txAAGBK4Lx8ufBb2Px57H6KEhGjIBc?=
 =?iso-8859-1?Q?RoUta/atE9H/EbmM7ZPzwDNOb3S9xMQLMtuHRe96ngBruG7lZqV6ouIs+V?=
 =?iso-8859-1?Q?5/TZzeYhZshQ4nhfPmUMua3LDQm2eVFR9OcAmpO1KgH8ronS0/maM9gNiA?=
 =?iso-8859-1?Q?JDOqW0lKVqdBjo09P8Ps6ntmFXX+7EUNtM6TrAOSnzJ21aQSwzVFa3hRWv?=
 =?iso-8859-1?Q?e7KoGPgsuOTq1kdfCnblks0LA+7mO4WAxN0qy4QdhfcAboP00zbQL7yEAD?=
 =?iso-8859-1?Q?TuBUnKeTj+BQvzFYOL6nnuRXWatWLnymm0wnLAilwiIDTG//zE2Sn+sbzg?=
 =?iso-8859-1?Q?EDhDQ07+Lb5P1mGhsq81t7FHFUV80z8ftxtfuhBQhxvIge?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR05MB4137.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41f125fd-1ab5-402b-be77-08df4f3dd9d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 23:58:37.5110
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xxpgY3pgCi1svwZrrsjXfEIwb4vDxO6Hj3+NYMikkzjfk2CLG9raLxVM/M/MpnF+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY3PR05MB8305

=0A=
On Mon, Nov 30, 2026, Joe Lawrence wrote:=0A=
> Can you take a look at=0A=
> tools/objtool/Documentation/{klp-write-tests.txt,klp-test-design.txt}=0A=
> (or point your AI agent there) and incorporate a test case into the=0A=
> objtool tests?=0A=
=0A=
Thanks, Joe. v2 adds the test in generic/, and it checks the bytes in=0A=
.rodata.cst8 rather than the label name, so it covers both compilers:=0A=
=0A=
https://lore.kernel.org/r/20261130-objtool-klp-cst-v2-0-2718c17fca37@vt.edu=
=0A=
=0A=
It fails with the fix reverted and passes with it, under gcc and clang.=0A=
=0A=
Thanks,=0A=
Binoy=0A=
=0A=
=0A=
