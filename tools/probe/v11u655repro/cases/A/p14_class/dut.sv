package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; (output logic o);
  localparam cfg_t C = CFG;
  class cc;
    logic [7:C.lo] m;
  endclass
  assign o = 0;
endmodule
