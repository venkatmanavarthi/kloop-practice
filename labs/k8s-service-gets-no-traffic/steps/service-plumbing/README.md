# Services, labels and endpoints

A Service picks its pods with a **label selector**, and keeps the list of matching, ready pod IPs in its **endpoints**. A request to the Service's address is forwarded to one of them, on the `targetPort`.

    kubectl -n catalog get svc catalog -o wide                  # SELECTOR column
    kubectl -n catalog get pods --show-labels
    kubectl -n catalog get pods -l app=catalog -o wide          # what the selector matches
    kubectl -n catalog get endpoints catalog                    # IP:port of each pod

## Your task

Write the catalog pods' **port** as the endpoints list it (the `targetPort`) into `notes/target-port.txt`, and the number of endpoints into `notes/endpoints.txt`.
