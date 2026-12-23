package pk;
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
endpackage
module top(output logic [31:0] o);
  import pk::*;
  assign o = pk::f(2) + f(1);
endmodule
