interface intf(input logic a, input logic b);
endinterface
module top;
logic a, b;
intf u(.a, .b);
endmodule
