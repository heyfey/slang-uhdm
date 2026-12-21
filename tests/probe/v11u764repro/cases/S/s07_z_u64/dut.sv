module c(output logic o);
  typedef logic [63:0] t_t;
  localparam t_t R = 64'h5a;
  localparam t_t P = R;
  assign o = 1'b0;
endmodule
module top(output logic o);
  c u(.o(o));
endmodule
