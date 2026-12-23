module sub #(parameter int W = 1) (output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  parameter s_t D = '{a: 8'hA5, b: 4'h3};
  localparam s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.W(2)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
