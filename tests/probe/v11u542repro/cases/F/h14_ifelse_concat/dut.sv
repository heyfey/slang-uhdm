function automatic logic f(input logic a, input logic b);
  if ({a, b} != 2'b00) return 1'b1; else return a;
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
