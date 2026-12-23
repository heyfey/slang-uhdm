typedef struct packed { logic [1:0] p; logic q; } in_t;
typedef enum logic {K0, K1} k_t;
typedef struct packed { in_t one; in_t [1:0] two; k_t k; } o_t;
interface ifm;
  o_t m;
  o_t ma [2];
endinterface
module ch(ifm i, input logic s, output logic [2:0] y);
  assign y = i.m.one ^ i.ma[s].two[1];
endmodule
module top(input logic s, output logic [2:0] y);
  ifm u ();
  ch c (.i(u), .s(s), .y(y));
endmodule
