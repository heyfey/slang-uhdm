module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  localparam int P = 8;
  typedef logic [7:0] t_t;
  let w(x) = 4'(x);
  wire [7:0] z = w(b);
  assign y = z;
endmodule
