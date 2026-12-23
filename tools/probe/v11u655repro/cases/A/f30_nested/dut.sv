package pk;
  typedef struct packed { logic [3:0] lo; logic [3:0] x; } in_t;
  typedef struct packed { logic [7:0] hi; in_t sub; } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, sub: '{lo: 4'h2, x: 4'h1}};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.sub.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
