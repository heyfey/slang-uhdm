module top(input logic k, output logic z);
  if (1) begin : blk
    enum bit {LO, HI} p = (1 > 0) ? HI : LO;
    assign z = p;
  end
endmodule
