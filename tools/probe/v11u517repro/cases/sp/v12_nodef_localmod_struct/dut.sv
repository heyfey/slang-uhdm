module leaf #(parameter type T = logic, parameter T P) (output logic [7:0] q);
  assign q = 8'(P);
endmodule
module dut (output logic [7:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t P = '{a: 4'd1, b: 4'd2};
  leaf #(s_t, P) u (.q(q));
endmodule
