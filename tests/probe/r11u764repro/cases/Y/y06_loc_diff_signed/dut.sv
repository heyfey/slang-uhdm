module top(output logic [7:0] o);
  typedef logic signed [7:0] t_t;
  typedef logic signed [3:0] s_t;
  localparam s_t A = -1;
  localparam t_t B = A;
  assign o = B;
endmodule
