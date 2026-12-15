package p;
  parameter int SW = 3;
  typedef struct packed { logic [SW-1:0] st; logic [7:0] off; logic en; } e_t;
  localparam logic [SW-1:0] StA = 3'd2;
  localparam logic [SW-1:0] StB = 3'd5;
  localparam int unsigned Off0 = 8;
  localparam e_t Tab [3] = '{
    '{st: StA, off: 8'd0,  en: 1'b1},
    '{st: StB, off: Off0,  en: 1'b0},
    '{st: StA, off: 8'd16, en: 1'b1}
  };
  localparam e_t One = '{st: StB, off: 8'd4, en: 1'b1};
endpackage
module rd import p::*; #(parameter int K = 1) (input logic [1:0] i, output e_t o, output logic [SW-1:0] s);
  assign o = Tab[i];
  assign s = Tab[K].st;
endmodule
module only_imports import p::*; (input logic a, output logic b);
  assign b = a;
endmodule
module dut import p::*; (input logic [1:0] i, input logic a, output e_t o0, output e_t o1, output logic [SW-1:0] s0, output logic [SW-1:0] s1, output logic b, output e_t one);
  rd u0 (.i(i), .o(o0), .s(s0));
  rd #(.K(2)) u1 (.i(i), .o(o1), .s(s1));
  only_imports u2 (.a(a), .b(b));
  assign one = One;
endmodule
