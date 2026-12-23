module top(input logic k, output logic z);
  generate
    begin : blk
      enum bit {LO, HI} p;
      assign p = k ? HI : LO;
      assign z = p;
    end
  endgenerate
endmodule
