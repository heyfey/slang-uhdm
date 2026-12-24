package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) if (k > 1) s = s + 1;

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
