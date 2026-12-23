program p(inout wire io, input logic en, input logic d);
assign io = en ? d : 1'bz;
endprogram
module top;
wire w;
logic e, d;
p u(w, e, d);
endmodule
