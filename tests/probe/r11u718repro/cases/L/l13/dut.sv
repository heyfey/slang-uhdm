package p;
  typedef struct packed { logic a; logic b; } info_t;
endpackage
module dut import p::*; (input logic [1:0] d, output logic [1:0] x);
  localparam info_t [1:0] Info = '{ '{a:1'b1, b:1'b0}, '{a:1'b0, b:1'b1} };
  assign x = d;
endmodule
