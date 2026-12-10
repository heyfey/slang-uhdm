package p;
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endpackage
module top(output logic [31:0] y);
  import p::*;
  assign y = p::f(1, 3);
endmodule
