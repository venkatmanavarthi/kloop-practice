package stock

import "testing"

func TestReportIsAlphabetical(t *testing.T) {
	got := Report(map[string]int{"pear": 2, "apple": 3, "fig": 1, "kiwi": 4, "date": 5, "lime": 1, "plum": 2, "mango": 1})
	want := "" +
		"apple    3\n" +
		"date     5\n" +
		"fig      1\n" +
		"kiwi     4\n" +
		"lime     1\n" +
		"mango    1\n" +
		"pear     2\n" +
		"plum     2\n" +
		"TOTAL   19\n"
	if got != want {
		t.Errorf("Report() =\n%s\nwant\n%s", got, want)
	}
}
