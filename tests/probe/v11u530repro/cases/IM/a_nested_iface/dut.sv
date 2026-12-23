// v11u530 attack IM: a nested pattern parameter imported into an interface and read there
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
interface bus_if;
  import pkg::*;
  logic [2:0] d;
  assign d = NEST.t;
endinterface
module top(output logic [2:0] o);
  bus_if b();
  assign o = b.d;
endmodule
