package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) case (k)
      1: s = s + 1;
      default: s = s + 2;
    endcase

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
