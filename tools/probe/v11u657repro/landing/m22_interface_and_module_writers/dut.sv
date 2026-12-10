package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
interface ifc(input logic [6:0] d);
  pk::alias_t s;
  assign s = d;
endinterface
module top(input logic [6:0] d, output logic o);
  ifc i (.d(d));
  pk::alias_t t;
  assign t = ~d;
  assign o = i.s.a[0] ^ t.a[1];
endmodule
