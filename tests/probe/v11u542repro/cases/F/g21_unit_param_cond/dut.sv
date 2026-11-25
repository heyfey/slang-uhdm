parameter logic UP = 1'b1;
function automatic logic f(input logic a, input logic b);
  if (UP) return a;
  return b;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
