function logic f(input logic a, input logic b);
  if (a) f = b;
  else f = 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
