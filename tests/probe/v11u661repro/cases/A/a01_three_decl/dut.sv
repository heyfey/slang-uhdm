module top(input logic k, output logic [2:0] z);
  if (1) begin : blk
    enum bit {LO, HI} p, q, r;
    assign p = k ? HI : LO;
    assign q = k ? LO : HI;
    assign r = HI;
    assign z = {p, q, r};
  end
endmodule
