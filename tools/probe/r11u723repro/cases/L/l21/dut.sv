package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter info_t [1:0] Info = '{ '{a:1'b1, b:3'd2}, '{a:1'b0, b:3'd5} };
endpackage
module dut import p::*; (input logic [1:0] d, output logic x);
  localparam info_t [1:0] Loc = Info;
  assign x = Loc[d[0]].a;
endmodule
