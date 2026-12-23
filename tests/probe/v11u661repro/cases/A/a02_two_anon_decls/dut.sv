module top(input logic k, output logic [2:0] z);
  if (1) begin : blk
    enum bit {LO, HI} p;
    enum logic [1:0] {X0, X1, X2} q;
    assign p = k ? HI : LO;
    assign q = k ? X2 : X0;
    assign z = {p, q};
  end
endmodule
