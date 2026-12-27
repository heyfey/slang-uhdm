module top(input logic b, output logic [7:0] o);
  typedef logic [7:0] t_t;
  localparam logic [7:0] A = 8'hA0;
  assign o = t_t'(A + b);
endmodule
