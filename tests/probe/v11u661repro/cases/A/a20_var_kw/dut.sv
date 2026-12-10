module top(input logic k, output logic z);
  if (1) begin : blk
    var enum bit {LO, HI} p;
    assign p = k ? HI : LO;
    assign z = p;
  end
endmodule
