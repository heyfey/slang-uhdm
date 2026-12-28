module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  localparam int P = 8;
  typedef logic [7:0] t_t;
  let w(x) = 4'(x);
  always_comb y = 8'(w(b));
endmodule
