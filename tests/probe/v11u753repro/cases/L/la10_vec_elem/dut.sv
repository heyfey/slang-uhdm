module top;
  function automatic int f();
    logic [7:0] a[string][];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
