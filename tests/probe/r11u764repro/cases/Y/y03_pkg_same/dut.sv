package pk;
  typedef logic [7:0] t_t;
endpackage
module top import pk::*; (output logic [7:0] o);
  localparam t_t A = 8'h5a;
  localparam t_t B = A;
  assign o = B;
endmodule
