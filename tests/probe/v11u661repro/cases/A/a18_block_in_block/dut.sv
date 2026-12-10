module top(input logic k, output logic z);
  if (1) begin : outer
    if (1) begin : inner
      enum bit {LO, HI} p;
      assign p = k ? HI : LO;
      assign z = p;
    end
  end
endmodule
