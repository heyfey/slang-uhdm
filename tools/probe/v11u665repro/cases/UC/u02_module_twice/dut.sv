module ch (input logic [7:0] i, output logic [7:0] o);
  typedef union packed { logic [7:0] v; logic signed [7:0] s; } u_t;
  u_t x;
  assign x = u_t'(i);
  assign o = x.v;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o1, o2);
  ch u1 (.i(i), .o(o1));
  ch u2 (.i(i), .o(o2));
endmodule
