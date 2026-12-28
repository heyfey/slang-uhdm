module top (input logic [7:0] b, output logic [7:0] y);
  typedef logic [7:0] t_t;
  let w(x) = t_t'(x);
  assign y = w(b);
endmodule
