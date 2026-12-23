package p;
  class base;
    typedef base arr_t[];
    arr_t kids;
    int v;
    extern function int f();
  endclass
  function int base::f();
    arr_t k;
    int n;
    n = 0;
    k = kids;
    foreach (k[i]) foreach (k[i].kids[j]) n += j;
    return n;
  endfunction
endpackage
module top;
endmodule
