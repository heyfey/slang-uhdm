package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] x1, x2, x3;
  assign x1 = 0;
  assign x2 = 0;
  assign x3 = 0;
  assign o = x1[7];
endmodule
