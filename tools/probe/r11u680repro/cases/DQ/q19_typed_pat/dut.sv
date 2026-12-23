module top(output logic [7:0] o);
  typedef logic [7:0] a_t [4];
  a_t m;
  assign m = a_t'{default: 8'h5};
  assign o = m[0];
endmodule
