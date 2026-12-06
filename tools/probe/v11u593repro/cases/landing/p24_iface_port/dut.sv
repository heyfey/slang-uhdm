interface ifc;
logic a, b;
endinterface
program p(ifc bus);
assign bus.a = bus.b;
endprogram
module top;
ifc f();
p u(f);
endmodule
