parameter K = 3;
module test;
function automatic logic f(input logic [K:0] x);
  logic [K:0] t;
  t = x;
  return t[0];
endfunction
logic y;
assign y = f(4'd1);
endmodule
