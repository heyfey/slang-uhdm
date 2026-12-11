typedef struct packed { logic [3:0] a; logic [3:0] b; } e_t;
interface ifx; e_t arr [4]; endinterface
module ch(ifx p, input logic [1:0] s, output logic [3:0] o); assign o = p.arr[s].a; endmodule
module mid(input logic [1:0] s, output logic [3:0] o [3]); for (genvar k = 0; k < 3; k++) begin : g ifx u (); ch c (.p(u), .s(s), .o(o[k])); end endmodule
module top(input logic [1:0] s, output logic [3:0] o [3], output logic [3:0] q [3]); mid m0(.s(s), .o(o)); mid m1(.s(s), .o(q)); endmodule
