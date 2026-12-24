package pk;
  function automatic int f(input int k);
    int data [4];
    int s = 0;
    foreach (data[k]) s = s + k;

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f(1);
endmodule
