import dictionary;


// Returns an iterable of the dict
fn iter_dict<K,V,S>(dict: dictionary<K,V>&) -> S[] {
    let array: S[>..] = [];
    dict.each() { k, v => array.push(S { k, v })};
    return array;
}

// Returns the first N elements of the array sorted by F
fn first_n<N, F: fn(N,N) -> bool>(array: N[:], cap: u64) -> N[] {
    let top: N[>..] = [];
    for i in array {
        if top.len == cap {
            if !F(i, top[top.len-1]) {
                continue;
            }
            top.pop();
        }
        var index = find_index(top) { !F(it, i) };
        if index == -1 {
            top.push(i);
        } else {
            top.insert_at(index, i);
        }
    }
    return top;
}