module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam int LO = 1;
  localparam int HI = LO + 1;
  for (genvar k = 0; k < 2; k++) begin : blk
    assign o[k][HI:LO] = m[k][2:1];
  end
endmodule
