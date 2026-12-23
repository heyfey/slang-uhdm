typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module child (input l2_t i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (output logic [7:0] o0, output logic [7:0] o1);
  child u0(.i(l2_t'{a: 4'd1, b: 4'd2}), .o(o0));
  child u1(.i(l2_t'{a: 4'd3, b: 4'd4}), .o(o1));
endmodule
