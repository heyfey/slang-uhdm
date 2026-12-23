package cs;
  typedef struct packed { logic [15:0] a16; logic [3:0] b4; } s_t;
  localparam s_t SC = '{a16: 16'(70000), b4: 4'(3)};
endpackage
module top(output logic [15:0] y, output logic [3:0] z);
  assign y = cs::SC.a16;
  assign z = cs::SC.b4;
endmodule
