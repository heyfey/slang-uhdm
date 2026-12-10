package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  typedef struct packed { logic [7:C.lo] f; logic g; } s_t;
  s_t sv;
  assign sv = 0;
  assign o = sv.g;
endmodule
