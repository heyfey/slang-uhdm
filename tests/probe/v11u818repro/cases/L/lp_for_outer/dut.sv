package pk;
  function automatic int f();
    int data [4];
    int s = 0;
    for (int k = 0; k < 2; k++) foreach (data[k]) s = s + k;

    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
