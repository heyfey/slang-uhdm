module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x) = (x);
  let u(z) = w(z) + 8'd1;
  assign y = u(b);
endmodule
