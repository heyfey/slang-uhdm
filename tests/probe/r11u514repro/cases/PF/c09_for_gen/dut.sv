package p;
  function int f(int i); return i; endfunction
endpackage
module top;
  import p::*;
  int x[2];
  for (genvar i = 0; i < 2; i++) begin : g
    initial x[i] = f(i);
  end
endmodule
