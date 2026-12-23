function automatic [7:0] incr(input [7:0] v);
  reg signed [7:0] tmp;
  tmp = v + 1;
  incr = tmp;
endfunction
function [7:0] f2;
  input signed [7:0] q;
  f2 = q;
endfunction
module dut(input logic [7:0] x, output logic [7:0] y);
  always_comb y = f2(x);
endmodule
