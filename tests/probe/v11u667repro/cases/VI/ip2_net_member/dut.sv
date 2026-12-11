package pk;
  typedef struct packed { logic [3:0] n; logic [3:0] d; } T;
endpackage
interface ifm; import pk::*; T ma [2]; endinterface
module ch(ifm i, input logic s, output logic [3:0] y);
  assign y = i.ma[s].d;
endmodule
module top(input logic s, output logic [3:0] y); ifm u (); ch c (.i(u), .s(s), .y(y)); endmodule
