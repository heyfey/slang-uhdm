module top (input logic [1:0] s, output logic [3:0] y);
  for (genvar i = 0; i < 4; i++) begin : g
    assign y[i] = (s == i[1:0]);
  end
endmodule
