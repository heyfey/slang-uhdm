package pk;
  typedef enum logic [3:0] {E0, E1, E2} e_t;
  typedef struct packed {
    logic [7:0] hi;
    e_t lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: E2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
