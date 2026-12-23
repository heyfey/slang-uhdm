module top(input logic [1:0] a, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    bit [7:0] m [4];
    if (1) begin : h
      int n [2];
    end
    assign y[i] = m[a][i];
  end
endmodule
