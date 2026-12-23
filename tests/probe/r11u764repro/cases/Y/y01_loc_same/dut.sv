module top(output logic [7:0] o);
  typedef logic [7:0] t_t;
  localparam t_t A = 8'h5a;
  localparam t_t B = A;
  assign o = B;
endmodule
