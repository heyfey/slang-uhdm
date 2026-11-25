logic g;
function automatic logic f(input logic a, input logic b);
  if (g) return a;
  return b;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
