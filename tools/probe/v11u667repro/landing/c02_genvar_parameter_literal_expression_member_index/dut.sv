typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ifa;
  s_t arr [4];
  logic [1:0] idx;
endinterface
module ch #(parameter int P = 1)(ifa p, input logic [1:0] s, output logic [3:0] o [4], output logic [3:0] q [4]);
  localparam int LP = 2;
  for (genvar i = 0; i < 4; i++) begin : g
    assign o[i] = p.arr[i].a;
  end
  assign q[0] = p.arr[P].a;
  assign q[1] = p.arr[LP].b;
  assign q[2] = p.arr[s + 2'd1].a;
  assign q[3] = p.arr[p.idx].a ^ p.arr[3].b;
endmodule
module top(input logic [1:0] s, output logic [3:0] o [4], output logic [3:0] q [4]);
  ifa u ();
  ch c (.p(u), .s(s), .o(o), .q(q));
endmodule
