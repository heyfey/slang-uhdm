package p;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } un_t;
  parameter un_t [1:0] UP = '{4'h9, 4'h6};
endpackage
module dut import p::*; (input logic s, output logic [3:0] o);
  assign o = UP[s];
endmodule
