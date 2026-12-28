module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x = 8'd1) = 4'(x);
  assign y = w() + w(c);
endmodule
