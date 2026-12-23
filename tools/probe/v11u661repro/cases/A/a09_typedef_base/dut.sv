module top(input logic k, output logic [1:0] z);
  typedef logic [1:0] w_t;
  if (1) begin : blk
    enum w_t {LO, HI} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
