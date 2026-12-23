function automatic logic f(input logic a, input logic b);
  assert (a || b);
  return a & b;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
