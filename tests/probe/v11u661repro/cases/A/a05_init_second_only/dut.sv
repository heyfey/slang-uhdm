module top(input logic k, output logic [1:0] z);
  if (1) begin : blk
    enum bit {LO, HI} p, q = HI;
    assign p = k ? HI : LO;
    assign z = {p, q};
  end
endmodule
