package p;
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endpackage
module top(output logic [31:0] y);
  import p::*;
  if (1) begin : g
    assign y = p::f(1);
  end
endmodule
