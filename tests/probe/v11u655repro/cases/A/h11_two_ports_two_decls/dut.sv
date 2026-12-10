package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (input logic [7:C.lo] a, input logic [7:C.lo] b, output logic o);
  assign o = a[7] ^ b[7];
endmodule
