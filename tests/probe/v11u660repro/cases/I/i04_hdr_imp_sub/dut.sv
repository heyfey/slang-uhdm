package p;
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endpackage
module top import p::*; (output logic [31:0] y);
  assign y = f(1, 3);
endmodule
