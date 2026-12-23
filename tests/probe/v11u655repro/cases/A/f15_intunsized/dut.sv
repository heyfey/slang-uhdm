package pk;
  typedef struct packed {
    logic [7:0] hi;
    int lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 'd2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
