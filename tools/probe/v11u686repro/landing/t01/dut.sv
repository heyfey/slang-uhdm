package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, input logic s, output logic [5:0] o);
  bundle_t b0;
  bundle_t b1;
  bundle_t b2;
  bundle_t b3;
  bundle_t b4 = '0;
  bundle_t b5;
  assign b0 = f;
  assign b1 = s ? f : ~f;
  assign b2 = bundle_t'(f);
  assign {b3} = f;
  always_comb b5 = b0;
  assign o = {b0.arr[1].v, b1.arr[0].v, b2.arr[2].v, b3.arr[3].v, b4.hdr[0], b5.arr[1].v};
endmodule
module top(input logic [23:0] f, input logic s, output logic [5:0] o);
  dut u(.f(f), .s(s), .o(o));
endmodule
