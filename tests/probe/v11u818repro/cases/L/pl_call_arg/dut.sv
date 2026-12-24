package pk;
  function automatic int g(int x);
    return x + 1;
  endfunction
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) s = s + g(k);

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
