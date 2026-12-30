interface intf(input logic a);
endinterface
module sub(intf i, input logic a);
endmodule
module top;
logic a;
intf i(.*);
sub u(.*);
endmodule
