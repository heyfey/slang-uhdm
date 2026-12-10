package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (input logic [7:C.lo] a, output logic o);
  logic [7:C.lo] vv;
  assign vv = a;
  assign o = vv[7];
endmodule
