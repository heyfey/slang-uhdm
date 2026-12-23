package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: {2'b00,2'b10}};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
