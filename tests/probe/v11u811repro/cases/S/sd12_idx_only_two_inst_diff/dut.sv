module sub #(parameter logic [7:0] V = 8'hA5) (output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: V, b: 4'h3};
  localparam s_t T [2] = '{0: D, default: D};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.V(8'h11)) u1(.o(o1));
  sub #(.V(8'h22)) u2(.o(o2));
endmodule
