// The nightly stock report: adds up the day's order batches and prints a total per SKU.
package main

import (
	"fmt"

	"example.com/inventory/internal/orders"
	"example.com/inventory/internal/stock"
)

func main() {
	batches := [][]orders.Line{
		{{SKU: "apple", Qty: 4}, {SKU: "pear", Qty: 2}},
		{{SKU: "apple", Qty: 1}, {SKU: "fig", Qty: 7}},
		{{SKU: "kiwi", Qty: 3}, {SKU: "pear", Qty: 5}, {SKU: "date", Qty: 2}},
		{{SKU: "lime", Qty: 6}, {SKU: "mango", Qty: 1}, {SKU: "plum", Qty: 2}},
	}
	fmt.Print(stock.Report(orders.Totals(batches)))
}
