package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    int b [4];
    foreach (data[k]) s = s + b[k];

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
