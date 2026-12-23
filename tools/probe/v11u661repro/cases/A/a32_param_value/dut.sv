module top #(parameter int V = 3) (input logic k, output logic [1:0] z);
  if (1) begin : blk
    enum logic [1:0] {LO, HI = V} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
