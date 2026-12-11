module top(input logic [3:0] c, output logic [3:0] o);
  for (genvar i = 0; i < 4; i++) begin : g
    assign o[i] = {2{c}}[i + 2];
  end
endmodule
