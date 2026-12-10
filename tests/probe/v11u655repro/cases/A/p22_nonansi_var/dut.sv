package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (a, o);
  output logic [7:C.lo] a;
  output o;
  assign a = 0;
  assign o = a[7];
endmodule
