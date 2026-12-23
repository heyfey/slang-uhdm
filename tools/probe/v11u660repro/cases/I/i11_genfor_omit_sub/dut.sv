package p;
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endpackage
module top(output logic [31:0] y [3]);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = f(1);
  end
endmodule
