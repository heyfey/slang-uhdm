typedef struct packed { logic a; logic [3:0] b; } s_t;
module sub (input logic i, output logic o);
  localparam s_t Q [2] = '{'{a: 1'b1, b: 4'd3}, '{a: 1'b0, b: 4'd2}};
  assign o = Q[i].a;
endmodule
module dut (input logic i, output logic [2:0] o);
  sub u0 (.i(i), .o(o[0]));
  sub u1 (.i(i), .o(o[1]));
  sub u2 (.i(i), .o(o[2]));
endmodule
