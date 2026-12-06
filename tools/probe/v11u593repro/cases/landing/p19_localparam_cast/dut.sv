program p(input logic i);
localparam W = 4;
logic [W-1:0] v;
assign v = W'(i);
endprogram
module top;
logic a;
p u(a);
endmodule
