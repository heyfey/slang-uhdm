module top(input logic k, output logic [2:0] z);
  for (genvar n = 0; n < 3; n++) begin : it
    enum logic [1:0] {LO = 'b0, HI = 'b11} p = HI;
    assign z[n] = p[0] ^ k;
  end
endmodule
