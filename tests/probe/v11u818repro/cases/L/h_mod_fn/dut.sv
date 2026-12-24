module top;
  function automatic int f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) s = s + k;
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
