module top(input logic k, output logic z);
  if (1) begin : blk
    enum logic {LO, HI} p;
    assign p = k ? HI : LO;
  end
  assign z = blk.p;
endmodule
