# Tags are names

An image is identified by its ID (`docker images` shows it). `name:tag` is a label pointing at an ID, and one image can have many: teams tag the same build `v2` and `stable`, for example. No tag means `latest`.

    docker images shop
    docker tag shop:v2 shop:stable
    docker images shop                      # same IMAGE ID, two tags

## Your task

Give the current `shop:v2` image a second tag, `shop:stable`.
