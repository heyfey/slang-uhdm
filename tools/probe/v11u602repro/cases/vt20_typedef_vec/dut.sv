module top(output logic o);
  typedef logic [1:-1] t_t;
  localparam t_t P = 3'b101;
  assign o = P[0];
endmodule
