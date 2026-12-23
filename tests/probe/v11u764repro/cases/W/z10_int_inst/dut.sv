module c(output logic o);
  typedef int unsigned t_t;
  localparam t_t R = 90;
  localparam t_t P = R;
  assign o = ^P;
endmodule
module top(output logic o);
  c u(.o(o));
endmodule
