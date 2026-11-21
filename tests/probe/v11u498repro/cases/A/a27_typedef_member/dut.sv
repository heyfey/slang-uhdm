package bp;
  typedef logic [11:0] word_t;
  typedef struct packed { word_t wd; logic flag; } bw_t;
  localparam bw_t BW = '{wd: 12'hABC, flag: 1'b1};
endpackage
module top(output logic [11:0] y, output logic f);
  assign y = bp::BW.wd;
  assign f = bp::BW.flag;
endmodule
