typedef struct packed { logic [3:0] a; logic [3:0] b; } e_t;
typedef enum logic [1:0] {K0, K1, K2, K3} k_t;
typedef struct packed { logic [3:0] v; logic [1:0] f; } n_t;
interface ifx;
  e_t arr [4];
  n_t nest;
  logic [1:0] idx;
  modport m(input arr);
endinterface
module ch(ifx.m p, input logic [1:0] s, output logic [3:0] o);
  assign o = p.arr[s].a;
endmodule
module top(input logic [1:0] s, output logic [3:0] o); ifx u (); ch c (.p(u.m), .s(s), .o(o)); endmodule
