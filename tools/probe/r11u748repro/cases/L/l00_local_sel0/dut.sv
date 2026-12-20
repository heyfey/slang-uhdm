package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  parameter pair_t [2:0] Pairs = '{
    '{hi: 4'd3, lo: 4'd1},
    '{hi: 4'd7, lo: 4'd2},
    '{hi: 4'd9, lo: 4'd4}
  };
endpackage
module dut (output logic [3:0] o);
  import p::*;
  localparam pair_t First = Pairs[0];
  assign o = First.hi;
endmodule
