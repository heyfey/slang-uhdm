package p;
  typedef struct packed {
    logic [3:0] hi;
    logic [3:0] lo;
  } pair_t;
  parameter pair_t [2:0] Pairs = '{
    '{hi: 4'd3, lo: 4'd1},
    '{hi: 4'd7, lo: 4'd2},
    '{hi: 4'd9, lo: 4'd4}
  };
  parameter pair_t [0:1] Up = '{
    '{hi: 4'd1, lo: 4'd0},
    '{hi: 4'd2, lo: 4'd1}
  };
endpackage
module with_ports import p::*; #(parameter int W = 4) (output logic [W-1:0] o);
  assign o = Pairs[1].hi ^ Up[0].lo;
endmodule
module without_ports import p::*; (output logic [3:0] o);
  assign o = Pairs[2].lo ^ Up[1].hi;
endmodule
module body_import (output logic [3:0] o);
  import p::*;
  localparam pair_t First = Pairs[0];
  assign o = First.hi;
endmodule
module top (output logic [3:0] a, output logic [3:0] b, output logic [3:0] c, output logic [3:0] d);
  with_ports #(.W(4)) u0 (.o(a));
  with_ports u1 (.o(b));
  without_ports u2 (.o(c));
  body_import u3 (.o(d));
endmodule
