module top;
  function automatic int f();
    int a[$][2][3];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
