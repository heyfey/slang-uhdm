package pk;
  localparam int V = 2;
endpackage
module top(input logic k, output logic [1:0] z);
  import pk::*;
  if (1) begin : blk
    enum logic [1:0] {LO, HI = V} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
