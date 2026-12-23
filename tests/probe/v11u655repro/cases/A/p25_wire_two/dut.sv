package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  wire [7:C.lo] w1, w2;
  assign w1 = 0;
  assign w2 = 0;
  assign o = w1[7] ^ w2[7];
endmodule
