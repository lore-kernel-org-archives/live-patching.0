Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=63.178.143.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383807;
	b=xBtxM0CdQUr/MizKJGJxGyDYcqiQu15+924SgjYrYKh1H+Z8SLHfnZv8YIaGEoysl05c
	 5E6dCS0+Rkb3ukRyvrPNAeImCXpSBUlrB9TBNyHjC3zqgyx4HjQ0OcpBnUcDTZnk32XLE
	 ks76Ow1fDrS6d3kfCEixgLpyhpuN756nF6s4wjow8PbqTg0IgSMAtalO9LaGONmOZVZvz
	 EM5HVIvwnynyw9Mc2pCMmgOnLq4CaaH3+Sa/ff4THMEal/WQcBzbyNUZf7kdaXBX13q3h
	 Zl19n2l7kL9aJp3NLt0O4dZbX+WiK82vgl6BdZgbMhCSPSTYk86LtXpvHAkUjSGpYuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=osuBZNmcROsDZIu677DxaBksOuJygqQOnNkTzs/c2cQ=;
	b=nGkYyzafX4KOGpcG5x5wWnLA5+Y6F4nPerHDRbba27H7KewG/fzo+2QnmSI89t5vViDZ
	 vmMvfvVaWKAdBs5PAQD9Pk2ygOXTRMZ9fKD9EbrIDsPPa78/wveuWKy4RH8GuxZdyfI2Z
	 Cq/dmqIuMih7qw/xIw7raON3XGvE95FzCY6xDnDFDwrdlDQUE7xQY5q0mCd6E7to4i0lI
	 jG5g3kRTP2C23gWuis3WI4PLe5HKDhGot5yqu+WCnSOVw8TURBPr/T8WDk5/6sadfhMgR
	 1NvfTAA6DmcW50cBkC6dAUTuj/vWKxvmwHqJKBXy+rye01MsrE8a87ZGjvGGGZrDPqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=aV4sIklq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=63.178.143.178
Received: from fra-out-010.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-010.esa.eu-central-1.outbound.mail-perimeter.amazon.com [63.178.143.178])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9218C606A33C
	for <live-patching@vger.kernel.org>; Fri,  4 Dec 2026 11:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9218C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=aV4sIklq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796383806; x=1827919806;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=osuBZNmcROsDZIu677DxaBksOuJygqQOnNkTzs/c2cQ=;
  b=aV4sIklqk76UdInwx457M6ADb75UAOcljBULuDCj1tJFWu5MThYwdC7h
   O2V/Ixxqat0z82+bQx1cVqb7u8YAK6pG+nN/zSLQDeW2lP3Ls8KyZJv0D
   pUhMRjrU2+AnWS0HKnT35Qv4MXjOLY2VTRrqIQefxgp0hlWnIDShS4b7F
   3d70skxzV0ShwxNoemRRrBGdxbfBrB+0RN/9Z/p/b6ji5BTXa5gSYpOex
   Ui3Kc+lvBZRi3I+kZ4SCHtJ69E0khPycC7sEUoZwTdcHENw4/v8x9zz8D
   T5eoRXePHFVXZrMKSbyV+G2EcEUpoHiadf8uHKnHv5Vc/Qit37N+vnDrC
   w==;
X-CSE-ConnectionGUID: I4p6C7lrTpumiVo8PgCMcg==
X-CSE-MsgGUID: uZNbEw6ZTtWIUKNKZ05maQ==
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="23895143"
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-010.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:30:05 +0000
Received: from EX19MTAEUC001.ant.amazon.com [54.240.197.233:19516]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.9.237:2525] with esmtp (Farcaster)
 id 9b39114c-14b0-4a55-937e-f2af29cea184; Fri, 4 Dec 2026 11:30:04 +0000 (UTC)
X-Farcaster-Flow-ID: 9b39114c-14b0-4a55-937e-f2af29cea184
Received: from EX19EXOEUC001.ant.amazon.com (10.252.51.133) by
 EX19MTAEUC001.ant.amazon.com (10.252.51.155) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 4 Dec 2026 11:30:04 +0000
Received: from EX19EXOEUC002.ant.amazon.com (10.252.51.145) by
 EX19EXOEUC001.ant.amazon.com (10.252.51.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 4 Dec 2026 11:30:04 +0000
Received: from FR6P281CU001.outbound.protection.outlook.com (10.252.51.199) by
 EX19EXOEUC002.ant.amazon.com (10.252.51.145) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Fri, 4 Dec 2026 11:30:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OiRqjlvGPku2uLIhsCRnHFOQkd7i6Dzjf8oPgqslhJiEuULUoa7HbKK4RBIM3NuUth8HxBsxtBG2lqJ1+mL8Y9bRTW5Mavd1UK+mFU6RNJxdQc5VfVn6SDv2D6S6taBUgi8mqmnvA9JI6X+u52ZJn3+GNXVoYK7IQAlV0mtJam258fxMlXbjT+8yb+JlTfdtKe2BMrPVHAtmDQt73ccp7gMGKtEA7p49gYJAm0H49pk2qCRLrV254zlQ3IRX/dIYF+t190FG8QHqEI3RaFYz3oQ3WECsw7VHmrzA+hr6ybF1Zf52ZPFPH7Uc92vaIixnYIgCXQ5yklxAnWUVQ/AUmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=osuBZNmcROsDZIu677DxaBksOuJygqQOnNkTzs/c2cQ=;
 b=IN4bhVRZTju1FzLS2eMZS0mhGkUgw4q/YdAZRDnQod2BxE04nS1n2wsxfliZ0Yb0jFJuz8f6LEMRa9bzS04ruATbaja+MtSQTg/G537ctbkIHNuHa+iYZwVrGVhpghQ1/BaNS41mrX5A81g0v2YVhinCefwe9JNOEmECRhnUDag7iQxH46K4wf+n7rqHdj898gwO9wnNzJiSkz+IMMd+fqbCsQ3IwlMMncha3efLhfzCcnDjRKtCcU1jzjSuPs4XPMYZ1KT1eS+rDvwBJBnQM6gtPKg3xfLHa6u4qRDwnHq8RjBP/cL1q3UXCttx3W/aHydL45c2oRI/0FRASlR2mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:8e::12)
 by BEZP281MB2231.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:56::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 11:29:59 +0000
Received: from FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM
 ([fe80::34f8:2527:2b12:d0cd]) by FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM
 ([fe80::34f8:2527:2b12:d0cd%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:29:59 +0000
From: "Kochmarla, Gyokhan" <gyokhan@amazon.de>
To: "live-patching@vger.kernel.org" <live-patching@vger.kernel.org>
CC: "Liebold, Simon" <simonlie@amazon.de>, "Achkasov, Egor"
	<eachkas@amazon.de>
Subject: [Discussion] Live Patch Loading Tools after kpatch-era
Thread-Topic: [Discussion] Live Patch Loading Tools after kpatch-era
Thread-Index: AQHdg+ELXj8gOYohLEiXMOucRmT9m7dMvEt+gAABIK0=
Date: Fri, 4 Dec 2026 11:29:59 +0000
Message-ID: <FR2P281MB15112A4E297475DACACD624EBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
References: <FR2P281MB1511A43A76F1C7766EAFB15FBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
 <FR2P281MB1511F160B0BC503BC5ED7C3BBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
In-Reply-To: <FR2P281MB1511F160B0BC503BC5ED7C3BBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FR2P281MB1511:EE_|BEZP281MB2231:EE_
x-ms-office365-filtering-correlation-id: c85a8c14-51df-4685-1b5d-08df51f9ee0f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|10086099003|18002099003|22082099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: d7crBu0jKL7NkAB6nI+Mt2dTQvokFpEnu0rvd+OkY/pjaWCTQ771ZXm2e2JXQXyPKNWn9yyldmH3q138jYs8MwDXd8sqdWtMgUK/yRbfGn2uZrGfBPBWrgwWnNWEmCySSlzk4KQ3SGzN8X/emRnWt6K+SKYUIKGLgpbh/xhMdCWu0GXcia0hTrsrz4RszCsCOOS/e6krB3qCXK7Sz1F3qH0GTm/Aq0XFreUmh37zw92fCthkTwfB13yBVBE7pXF3xMgNCoUJsCf5Dj2+1HELHGn1Wpf4l8sar3I8MdBv1z/aYYjCvP5qUyJ3DbsEA800/F6imXUATsGXxF3YMG2xV+JBCNWK5eQob6khWNcE1VBwb76GzMp9i3TjIaUM9jJprrXuXBOkN3X+4pnQHwmzqnJISqrCPRHTBHbcsLkzsJ3D7n8LO8G1r1hecdr5VKShIhIu90GNQAUMqDrdPHX8eK9ycSvO5mezjvZ2JLldlyUz6PN/CcnlOsZViRhQhSwiiKQ0/xG9KDb/kqffYuvB6pdfClJ/kSHFc1AmNrcVp9IS62uc4YjScNdvKjEU6WTEtZ8yQ6kSwigKblG1OfRzv3zdxzRpLLoYZqfMLDWIY2lre9YlBeHA2NgHve+cGNbVwHhj3Ig6sDYKE6yea/yHXRrnGWo9Pqen4AnHLCkYXz3QGjsKAV1OPbHEYLlOBnxAJEHv6zGdCWc9vWxYoc7xLCOkJK6UMWvbF5R62i9l6uI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(10086099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?zNGJ+bW+0PCrdNTJOipvS69V2NoNWKeW4mfTbjosiVERYUDPEaXUE785lq?=
 =?iso-8859-1?Q?okFJ/YKmpVDTxhWDfKQITySVT8pR8MIZUni1N3patFj9ng2l2Tkcn+ux+l?=
 =?iso-8859-1?Q?Jq9OoxcCRYSJqAG2rVzxYJenMFjTDhCfZgAwShqlf+n7C3mAhqwsQ8pVd/?=
 =?iso-8859-1?Q?mf8G9wNaRjJn1Qe4jipdBH2cjtKHL6dD5H9pK+nFIjSwR0/6bNbzyKj+RM?=
 =?iso-8859-1?Q?c42T21nlkGQyD3DbaDXA2Xh9NdN3uq9XlSs5+w9SWDeooTxDsahniq4nwT?=
 =?iso-8859-1?Q?uXbBAowJHTZrLlFNXw5LRjMKiTvG5ez1ubQCK2SQEzmYyaqATXar5nT9+W?=
 =?iso-8859-1?Q?JrUWCNW/P955pvfsS0Q5W3v3Uv9fWi7/Z4+AfJNRAM7zX42rE42bnUMVlz?=
 =?iso-8859-1?Q?QTVjNb+mjPgCaP0C7zd4Gp8GjKP7qA2bgph1pc/TPII5SkHyX1s6uA//Ou?=
 =?iso-8859-1?Q?jPWlAwsN0bTdF+ETo9knNv3Vu3p8Iojtom9dVhC/SVLUgakHvW6NnVwe7r?=
 =?iso-8859-1?Q?ip6Y9iRFlCRkfw7rwjNE6/p16Jz+Y25DvOIOlmKdAhNW+NyXxAKiJQy8+F?=
 =?iso-8859-1?Q?M46Wf+l7Ns3p7B+bjR7aGpr0QM4zfffbKxrwlpei2OzfoehYAkS396Wifj?=
 =?iso-8859-1?Q?sVlezg00CmUGOLpylebK1JlJbTmpPXQySy/bzQrl7VlYY3j+Vc/WEPQ/PY?=
 =?iso-8859-1?Q?GHk9lyBs+Lp1uQHQm77vB0C+FzmvCNw9WRGAp6fN4pmR7F7loD5M7jqVHt?=
 =?iso-8859-1?Q?d++84HPVIYC0KUf83/XOM+ECMTtRmF2snPu3DcbMVx+hITA4KElHB5rS2V?=
 =?iso-8859-1?Q?3wfjP5pvHq7PbI1SpanH+GlnvsdCEVL8BLWQfU+gwfMgTjGOoaoBUw89Jq?=
 =?iso-8859-1?Q?sBlYwOj7JTo3TtBiolpY8ZcsGdvhcpyQOp7X2el6zcFwDEKM8yhaAgAr1C?=
 =?iso-8859-1?Q?5jhJqitCVHXBUYQ92O66FiQz+lw1w3NQK806lmGwTe9a6iCGVOAJmGkwXx?=
 =?iso-8859-1?Q?S152uV/KQ6Ybr0+X2HCWIGLq/mXsHwlrLx21W6tey/ocahjyas6GIIByy8?=
 =?iso-8859-1?Q?g1c5W4MgEiYTyKMT0niczOaCWX+VcKsBPx45ZmdZvMDNw7LauQSXFQH1Na?=
 =?iso-8859-1?Q?n6m3JHyioUaNbFlF5S/uGEWktYo5MhEC4MYVy2qy1jVpWM2C97X8QYtsPV?=
 =?iso-8859-1?Q?JIjS0CJkIbm7j0MN4p8dvVToDz2YGipk64DJ3QZ3i47GccN5XYgwAsowY0?=
 =?iso-8859-1?Q?IOlTbjxrn1T+9xZZJSN3KcaD5Js9jWhYwVPZ7gxfrko7rnS5yTSC06z+XK?=
 =?iso-8859-1?Q?ttNZuV4Y6i3JINC/GOo9nVTQMQqF/UlWmc49hrOlVY5LuI533r4slvAcPk?=
 =?iso-8859-1?Q?t6heVa+5BOgNi8woJK9CbvBb057wxROZ4Q6nZXs0bnw3DfHFDmVYippWsX?=
 =?iso-8859-1?Q?TwBgNWFbhBjHRyMUdCNCFSFBzG2nqascfy6DP8dSy3Wh5hFsdy/yWMLCGZ?=
 =?iso-8859-1?Q?Zi16rNJS9X/4ZwBpH33JfcGcjR0uiSCtg2L0P7dYo6/GoDjO82F+frQk8/?=
 =?iso-8859-1?Q?ELCzeQWckLk7dPFlgCB2fhKQsY9SpBRzJdamlQAZH5h19zwQIyo7xcTypt?=
 =?iso-8859-1?Q?u2RQWLYFHFrg3V1JczdfkYZacER7DZS+dAsch+Nh24XH2DTjENVwwL0Zcw?=
 =?iso-8859-1?Q?JIWUvOW79e/o0fPyMRUTZECWV2Lg5xesIw0KL+8JTqVJRdLMIy8/6KH0JL?=
 =?iso-8859-1?Q?TCilBu1831LQ9lcDhTHjy7SehoLoKA8gDiHM7ObVWTlZcT?=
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
X-Exchange-RoutingPolicyChecked: SbbZXf5GlU7Kuc1kfHapKjMFSHxI2JwvsMJ+BsKgeJxwp0cJWnoyZ3hXrhm+D4n5vzZW3WEeL/S8OVMu7u50guf55U/+KQFJRHbqxfvk/12AS8kkxOmWkyS6uPV0yOA9sUrEcRlu/eYA4CAhXP/h6jMRl68mu6aEumYDNXyF3X44s4Hm+B2EFbYnn9w+hIZ6/LZqrk/aqF2de+qLXr3yG51EwV2FWQD9U/OKZImd+Ql1KGk8N73xREb6ZKb9kBojqAz6NAzUZw7CwatD6zzpHO7nSx0istVAdA3D3HPUu+aql13oph1FbvkJo5Fw0SrmwGZ3xvTWFpGfPx+jCRp45g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c85a8c14-51df-4685-1b5d-08df51f9ee0f
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 11:29:59.2245
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rwHUHDndogTLqxnrjKpn+KxrlAJkSj0e3u+cPoRZOdb3JeVqsLSLsoEVQt1wWfujJPWrla8WeOZrCLkoTQjabg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BEZP281MB2231
X-OriginatorOrg: amazon.de

Hello all,=0A=
=0A=
With the kpatch being in maintenance mode and klp-build is about only produ=
cing the build, is the kpatch load/install utility also got deprecated? If =
so, what's the recommended way to load livepatches, handle stalled transiti=
ons and/or persist the module load behavior across reboots? I see that many=
 distros use kpatch still to load (some use insmod, but doesn't help with m=
any cases, or write their wrappers around insmod like Ubuntu); but could no=
t find any suggestion to unify loading part.=0A=
=0A=
Thanks,=0A=
Regards=0A=
Gyokhan Kochmarla=0A=
=0A=
Amazon Web Services=
