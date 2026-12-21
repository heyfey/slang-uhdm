module top(output logic [7:0] o);
  typedef logic [7:0] t_t;
  localparam logic [7:0] A = 8'h5a;
  localparam t_t B = A;
  assign o = B;
endmodule
