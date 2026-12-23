program p(input logic i, output logic o);
assign o = i;
endprogram
module top;
logic a;
p u(.i(a), .o());
endmodule
