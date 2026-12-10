module top(input logic k, output logic z);
  if (1) begin : blk
    always_comb begin
      enum bit {LO, HI} p;
      p = k ? HI : LO;
      z = p;
    end
  end
endmodule
