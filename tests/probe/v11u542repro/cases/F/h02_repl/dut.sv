function automatic logic f(input logic a, input logic b);
  if ({2{a}} == 2'b11) return 1'b1;
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
