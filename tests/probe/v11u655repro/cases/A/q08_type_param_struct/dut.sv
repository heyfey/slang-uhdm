package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
endpackage
module dut import pk::*; #(parameter type T = cfg_t, parameter T C = '{hi: 8'd9, lo: 4'h2}) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
