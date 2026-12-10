package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  localparam logic [7:C.lo] Q = 6'd3;
  logic [7:C.lo] vv;
  assign vv = Q;
  assign o = vv[7];
endmodule
