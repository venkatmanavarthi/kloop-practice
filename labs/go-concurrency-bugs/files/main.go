package main

import (
	"fmt"

	"example.com/pricer/internal/batch"
	"example.com/pricer/internal/stats"
)

func main() {
	views := stats.New()
	prices := batch.PriceAll([]string{"apple", "pear", "plum"}, func(sku string) int {
		views.Hit(sku)
		return len(sku) * 100
	})
	fmt.Println(len(prices), "prices;", views.Get("apple"), "view of apple")
}
