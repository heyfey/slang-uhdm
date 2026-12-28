module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x, z = 8'd2) = 4'(x) + z;
  wire [7:0] q = w(b);
  assign y = q;
endmodule
