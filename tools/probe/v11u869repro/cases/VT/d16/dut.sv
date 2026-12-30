module top(input logic [7:0] a, output logic z);
  if (1) begin : g
    assign z = a inside {[8'd100 +/- 8'd5]};
  end
endmodule
