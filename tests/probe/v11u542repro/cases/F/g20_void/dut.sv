logic gv;
function automatic void f(input logic a, input logic b);
  if (a) gv = b;
endfunction
module dut (input logic a, input logic b, output logic o);
  always_comb begin f(a, b); o = a; end
endmodule
