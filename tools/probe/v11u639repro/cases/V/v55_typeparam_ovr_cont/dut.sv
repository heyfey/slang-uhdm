typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
typedef struct packed { logic [3:0] a; logic [3:0] b; } m2_t;
module sub #(parameter type T = l2_t) (output logic [7:0] o);
  assign o = T'{a: 4'd1, default: '0};
endmodule
module dut (output logic [7:0] o1, o2);
  sub u1(.o(o1));
  sub #(.T(m2_t)) u2(.o(o2));
endmodule
