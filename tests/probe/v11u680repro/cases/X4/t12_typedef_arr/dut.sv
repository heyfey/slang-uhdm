module top(output logic [7:0] o);
  typedef logic [7:0] arr_t [0:1];
  arr_t m;
  assign m = '{default: 8'h22};
  assign o = m[0];
endmodule
