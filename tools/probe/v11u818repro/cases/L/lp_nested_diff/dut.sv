package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    int m [2][3];
    int k;
    int j;
    foreach (m[k]) foreach (m[k][j]) s = s + k + j;

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
