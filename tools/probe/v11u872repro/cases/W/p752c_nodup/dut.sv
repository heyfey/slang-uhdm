interface simple_bus;
logic req, gnt;
endinterface: simple_bus
module memMod (simple_bus sb_intf, input logic clk);
endmodule
module top;
logic clk = 0;
simple_bus sb_intf();
memMod mem (.*);
// implicit port connections
endmodule
