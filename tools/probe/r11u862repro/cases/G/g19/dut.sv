interface intf(input a);
wire a;
endinterface
module top;
logic a;
intf u(.a(a));
endmodule
