module top(input logic [7:0] c, output logic [3:0] e [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign e[i] = {2{c}}[11:8];
  end
endmodule
