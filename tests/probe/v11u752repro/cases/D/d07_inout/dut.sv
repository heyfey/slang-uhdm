package pk; typedef logic [3:0] mubi_t; endpackage
module sub import pk::*; (inout wire mubi_t io);
endmodule
module top(inout wire [3:0] io); if (0) begin : g sub u(.io(io)); end endmodule
