package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) $display("%0d", k);

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
