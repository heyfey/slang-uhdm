interface intf(input logic a, input logic b);
endinterface
module top;
logic a, b, x;
intf u(.b(x), .*);
endmodule
