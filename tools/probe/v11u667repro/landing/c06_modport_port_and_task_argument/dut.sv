typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ifa;
  s_t arr [4];
  modport rd (input arr);
endinterface
module ch(ifa.rd p, input logic [1:0] s, output logic [3:0] o, output logic [3:0] q);
  task automatic t(input logic [1:0] k, output logic [3:0] r);
    r = p.arr[k].b;
  endtask
  always_comb begin
    o = p.arr[s].a;
    t(s, q);
  end
endmodule
module top(input logic [1:0] s, output logic [3:0] o, output logic [3:0] q);
  ifa u ();
  ch c (.p(u.rd), .s(s), .o(o), .q(q));
endmodule
