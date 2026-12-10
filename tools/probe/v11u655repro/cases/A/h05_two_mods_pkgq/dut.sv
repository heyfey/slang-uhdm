package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module m1 (output logic o);
  logic [7:pk::CFG.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
module dut (output logic o, p);
  logic [7:pk::CFG.lo] ww;
  assign ww = 0;
  m1 u (.o(o));
  assign p = ww[7];
endmodule
