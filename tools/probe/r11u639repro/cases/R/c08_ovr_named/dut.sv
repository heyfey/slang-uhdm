typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub #(parameter l2_t P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module dut (output logic [7:0] o);
  sub #(.P(l2_t'{a: 4'd1, b: 4'd2})) u(.o(o));
endmodule
