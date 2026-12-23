module top(input logic k, output logic [2:0] z);
  for (genvar n = 1; n < 4; n++) begin : it
    enum logic [2:0] {LO = 3'd0, HI = n} p;
    assign p = k ? HI : LO;
    assign z[n-1] = p[0];
  end
endmodule
