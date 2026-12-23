function automatic logic g(input logic x);
  return ~x;
endfunction
function automatic logic f(input logic a, input logic b);
  if (g(a)) return b;
  else return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
