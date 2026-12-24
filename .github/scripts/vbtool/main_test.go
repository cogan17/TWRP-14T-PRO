package main

import "testing"

// fingerprints as found in the official ROMs of these versions
func TestHyperos(t *testing.T) {
	const a, b = "Xiaomi/hal_mgvi_64_armv82_mt6989", "/mgvi_64_armv82:14/UP1A.231005.007/"
	for print, want := range map[string]string{
		a + "_global" + b + "OS3.0.302.0.WNNIDXM:user/release-keys":         "OS3.0.302.0.WNNIDXM",
		a + "_eea" + b + "OS4.0.1.0.XNNEUXM:user/release-keys":              "OS4.0.1.0.XNNEUXM",
		a + "_eea" + b + "V816.0.11.0.UNNEUXM:user/release-keys":            "OS1.0.11.0.UNNEUXM",
		a + "_eea" + b + "V14.0.1.0.UNNEUXM:user/release-keys":              "",
		a + "_global" + b + "eng.builder:userdebug/test-keys":               "",
		"Xiaomi/other_mt6985" + b + "OS3.0.302.0.WNNIDXM:user/release-keys": "",
		"": "",
	} {
		if got := hyperos(print); got != want {
			t.Errorf("%q: %q, want %q", print, got, want)
		}
	}
}
