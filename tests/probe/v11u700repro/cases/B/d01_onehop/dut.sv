module top #(parameter int W = 8) (output logic [3:0][1:0][2:0] o);
  if (1) begin : g0
    if (1) begin : g
      localparam int N = W / 4;
      logic [3:0][1:0][2:0] m;
      for (genvar j = 0; j < 8; j++) begin : h
        assign m[j / N][j % N] = 3'(j);
      end
      assign o = m;
    end
  end
endmodule
