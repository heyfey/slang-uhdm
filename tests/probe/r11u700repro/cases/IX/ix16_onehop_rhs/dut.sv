module top #(parameter int W = 8) (input logic [3:0][1:0][2:0] i, output logic [7:0] o);
  if (1) begin : g
    localparam int N = W / 4;
    for (genvar j = 0; j < W; j++) begin : h
      assign o[j] = i[j / N][j % N][0];
    end
  end
endmodule
