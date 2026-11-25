function automatic logic g(input logic [1:0] x); return x[0]; endfunction
function automatic logic f(input logic a, input logic b);
  if (g({a, b})) return 1'b1;
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
