module top(input logic [7:0] a, output logic z);
  for (genvar i = 0; i < 3; i++) begin : g
    logic y;
    assign y = a inside {[8'd100 +/- 8'd5]};
  end
endmodule
