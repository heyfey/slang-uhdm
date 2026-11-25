interface bi; logic v; modport host(input v); endinterface
module a #(parameter int N = 2) (input logic clk, bi.host q [N]);
endmodule
module top; endmodule
