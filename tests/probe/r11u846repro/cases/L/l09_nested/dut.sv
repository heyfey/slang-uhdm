module top (input logic [7:0] b, output logic [7:0] y);
  let u(z) = z + 1;
  let w(x) = u(x);
  assign y = w(b);
endmodule
