package pk; typedef logic [3:0] mubi_t; endpackage
interface ifc import pk::*; (input mubi_t a);
  logic [3:0] o;
  assign o = a;
endinterface
module top(input logic [3:0] a); if (0) begin : g ifc i0(.a(a)); end endmodule
