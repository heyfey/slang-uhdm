module top (input logic [7:0] b, output logic [7:0] y);
  let w(x = 8'd1) = 8'(x[3:0]);
  assign y = w();
endmodule
