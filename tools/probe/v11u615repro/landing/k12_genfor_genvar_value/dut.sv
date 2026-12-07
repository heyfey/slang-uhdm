module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top; logic [7:0] o [2];
  for (genvar i = 0; i < 2; i++) begin : g
    m #(.A(i)) u(o[i]);
  end
endmodule
