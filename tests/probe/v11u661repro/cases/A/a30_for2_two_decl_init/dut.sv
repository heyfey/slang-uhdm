module top(input logic k, output logic [3:0] z);
  for (genvar n = 0; n < 2; n++) begin : it
    enum logic {LO = 1'b0, HI = 1'b1} p = HI, q = LO;
    assign z[2*n] = p ^ k;
    assign z[2*n+1] = q;
  end
endmodule
