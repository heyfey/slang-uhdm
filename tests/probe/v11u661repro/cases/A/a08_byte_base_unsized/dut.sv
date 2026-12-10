module top(input logic k, output logic [7:0] z);
  if (1) begin : blk
    enum byte {LO = 'h1, HI = 'h7F} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
