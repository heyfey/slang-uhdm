module top #(parameter int W = 8) (input logic [3:0][1:0][2:0] mi, output logic [7:0] q);
  if (1) begin : g0
    if (1) begin : g
      localparam int N = W / 4;
      for (genvar j = 0; j < 8; j++) begin : h
        assign q[j] = mi[j / N][j % N][0];
      end
    end
  end
endmodule
