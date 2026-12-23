program p(input logic [3:0] i, output logic [3:0] o);
function automatic logic [3:0] f(logic [3:0] x);
  return x + 4'd1;
endfunction
assign o = f(i);
endprogram
module top;
logic [3:0] a, b;
p u(a, b);
endmodule
