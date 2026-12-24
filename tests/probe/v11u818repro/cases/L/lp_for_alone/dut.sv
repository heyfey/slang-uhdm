package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    for (int k = 0; k < 4; k++) s = s + k;

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
