module top(input logic [7:0] a, output logic z [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign z[i] = a inside {[8'd100 +/- 8'd5]};
  end
endmodule
