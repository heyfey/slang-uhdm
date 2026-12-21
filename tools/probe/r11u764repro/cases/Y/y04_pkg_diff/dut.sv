package pk;
  typedef logic [7:0] t_t;
  typedef logic [3:0] s_t;
endpackage
module top import pk::*; (output logic [7:0] o);
  localparam s_t A = 4'h5;
  localparam t_t B = A;
  assign o = B;
endmodule
