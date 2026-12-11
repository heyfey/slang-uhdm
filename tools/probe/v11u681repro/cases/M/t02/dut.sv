package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef struct packed { logic v; logic w; } small_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [3:0] hdr; entry_t [1:0] arr; })
  (input bundle_t pin, output bundle_t pout, output logic o);
  bundle_t b;
  localparam type loc_t = struct packed { entry_t e; logic k; };
  loc_t l;
  assign b = pin;
  assign pout = b;
  assign l = {b.arr[0], b.hdr[0]};
  assign o = b.arr[1].v ^ l.e.v;
endmodule
module top(input logic [11:0] a, input logic [7:0] c, output logic [11:0] x, output logic [7:0] y,
           output logic o0, output logic o1);
  dut u0(.pin(a), .pout(x), .o(o0));
  dut #(.entry_t(ap::small_t)) u1(.pin(c), .pout(y), .o(o1));
endmodule
