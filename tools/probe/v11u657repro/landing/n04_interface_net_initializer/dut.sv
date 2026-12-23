package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
interface ifc(input logic [6:0] d);
  wire [$bits(pk::alias_t)-1:0] m = ~d;
  logic [$bits(pk::alias_t)-1:0] v;
  assign v = m;
endinterface
module top(input logic [6:0] d, output logic o);
  ifc i (.d(d));
  assign o = i.v[2];
endmodule
