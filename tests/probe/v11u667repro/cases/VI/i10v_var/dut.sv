package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } e_t;
  typedef enum logic [1:0] {K0, K1, K2, K3} k_t;
endpackage
interface ifx; import pk::*; e_t arr [4]; endinterface
module ch #(parameter int P = 2) (ifx p, output logic [3:0] o);
  import pk::*;
  logic [1:0] vv; assign vv = 2'd2;
  assign o = p.arr[vv].a;
endmodule
module top(output logic [3:0] o); ifx u (); ch c (.p(u), .o(o)); endmodule
