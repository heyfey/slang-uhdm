module top(input logic k, output logic [1:0] z);
  if (1) begin : b1
    enum bit {LO, HI} p;
    assign p = k ? HI : LO;
    assign z[0] = p;
  end
  if (1) begin : b2
    enum bit {LO, HI} p;
    assign p = k ? LO : HI;
    assign z[1] = p;
  end
endmodule
