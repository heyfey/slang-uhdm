module c(output logic o);
  typedef logic signed [95:0] t_t;
  localparam t_t R = {32'h1, 32'h2, 32'h3};
  localparam t_t P = R;
  assign o = 1'b0;
endmodule
module top(output logic o);
  c u(.o(o));
endmodule
