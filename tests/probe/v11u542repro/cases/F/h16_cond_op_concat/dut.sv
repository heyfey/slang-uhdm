function automatic logic f(input logic a, input logic b);
  if (a ? {a, b} == 2'b11 : b) return 1'b1;
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
