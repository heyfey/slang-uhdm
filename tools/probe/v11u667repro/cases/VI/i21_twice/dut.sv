typedef struct packed { logic [3:0] a; logic [3:0] b; } e_t;
typedef enum logic [1:0] {K0, K1, K2, K3} k_t;
typedef struct packed { logic [3:0] v; logic [1:0] f; } n_t;
interface ifx;
  e_t arr [4];
  n_t nest;
  logic [1:0] idx;
endinterface
module ch(ifx p, input logic [1:0] s, output logic [3:0] o);
  assign o = p.arr[s].a;
endmodule
module mid(input logic [1:0] s, output logic [3:0] o); ifx u (); ch c (.p(u), .s(s), .o(o)); endmodule
module top(input logic [1:0] s, output logic [3:0] o, output logic [3:0] o2); mid m0(.s(s), .o(o)); mid m1(.s(s), .o(o2)); endmodule
