module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  for (genvar i = 1; i < 3; i++) begin : g
    assign o[0][i:i] = m[0][i:i];
    assign o[1][i:i] = m[1][i:i];
  end
endmodule
