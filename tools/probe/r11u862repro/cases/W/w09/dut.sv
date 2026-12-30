interface intf(input logic a);
endinterface
module top;
logic a;
intf u(.a);
endmodule
