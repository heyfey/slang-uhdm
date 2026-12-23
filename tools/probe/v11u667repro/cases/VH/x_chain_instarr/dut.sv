typedef struct packed { logic [3:0] a; logic [3:0] b; } e_t;
interface ifx; e_t arr [4]; endinterface
module ch(ifx p, input logic [1:0] s, output logic [3:0] o); assign o = p.arr[s].a; endmodule
module mid(ifx q, input logic [1:0] s, output logic [7:0] o); ch c [2] (.p(q), .s(s), .o(o)); endmodule
module top(input logic [1:0] s, output logic [7:0] o); ifx u (); mid m(.q(u), .s(s), .o(o)); endmodule
