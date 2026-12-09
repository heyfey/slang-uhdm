module top(input logic [1:0][7:0] iv, output logic o);
  typedef logic [8-1:0] td_t;
  td_t [1:0] vv;
  assign vv = iv;
  assign o = vv[0][0];
endmodule
