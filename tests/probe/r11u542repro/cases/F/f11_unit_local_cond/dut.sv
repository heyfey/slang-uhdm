function automatic logic f(input logic a, input logic b);
  logic t;
  t = a ^ b;
  if (t) return b;
  else return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
