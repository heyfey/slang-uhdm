module top (input logic [7:0] b, output logic [7:0] y);
  typedef logic [7:0] t_t;
  assign y = t_t'(b);
endmodule
