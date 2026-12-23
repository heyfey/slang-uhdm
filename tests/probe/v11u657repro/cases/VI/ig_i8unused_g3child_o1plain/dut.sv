package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module child(input logic [$bits(pk::alias_t)-1:0] d, output logic o);
  assign o = d[1];
endmodule
module side(input logic a, output logic b);
  import pk::*;
  assign b = a;
endmodule
module top(input logic [6:0] d, output logic [4:0] o);
  for (genvar i = 0; i < 3; i++) begin : gl
    child u(.d(d), .o(o[i]));
  end
  child ua(.d(d), .o(o[3]));
  child ub(.d(d), .o(o[4]));
  logic sa, sb;
  side u_side(.a(sa), .b(sb));
endmodule
