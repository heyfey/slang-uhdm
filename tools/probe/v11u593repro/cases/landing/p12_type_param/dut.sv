program p #(type T = logic) (input T i);
T x;
assign x = i;
endprogram
module top;
logic [3:0] a;
p #(logic [3:0]) u(a);
endmodule
