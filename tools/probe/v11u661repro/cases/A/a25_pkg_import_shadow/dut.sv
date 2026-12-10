package pk;
  localparam int LO = 7;
  localparam int W = 2;
endpackage
module top import pk::*; (input logic k, output logic [1:0] z);
  if (1) begin : blk
    enum logic [1:0] {LO, HI = W} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
