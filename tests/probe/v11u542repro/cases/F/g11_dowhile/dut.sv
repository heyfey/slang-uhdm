function automatic logic f(input logic a, input logic b);
  logic r;
  r = a;
  do r = b; while (r && a);
  return r;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
