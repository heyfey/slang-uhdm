program p(input logic i, output logic o);
assign o = i;
endprogram
interface ifc;
logic a, b;
p u(a, b);
endinterface
module top;
ifc f();
endmodule
