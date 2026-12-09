module top(output logic o);
  localparam int N = 16;
  typedef logic [$clog2(N)-1:0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
