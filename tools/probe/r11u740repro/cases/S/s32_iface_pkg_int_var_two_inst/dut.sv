package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t T [3] = '{'{a: 4'd1, b: 4'd2}, '{a: 4'd3, b: 4'd4}, '{a: 4'd5, b: 4'd6}};
  localparam int I [3] = '{7, 8, 9};
  localparam s_t L [3] = '{8'h12, 8'h34, 8'h56};
endpackage
interface ifc import p::*; (input logic [1:0] i);
  int o;
  assign o = I[i];
endinterface
module dut (input logic [1:0] i, output int o1, output int o2);
  ifc u1 (.i(i));
  ifc u2 (.i(i));
  assign o1 = u1.o;
  assign o2 = u2.o;
endmodule
