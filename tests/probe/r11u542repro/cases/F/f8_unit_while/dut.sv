function automatic logic f(input logic a, input logic b);
  logic r;
  r = 1'b0;
  for (int i = 0; i < 2; i++) if (a) r = b;
  return r;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
