package p;
  typedef struct packed { logic l; logic [1:0] m; } c_t;
  parameter c_t A [2] = '{'{l: 1'b0, m: 2'd1}, '{l: 1'b1, m: 2'd2}};
endpackage
module sub #(parameter p::c_t P [2] = p::A) (output logic [2:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut #(parameter p::c_t Q [2] = p::A) (output logic [2:0] y);
  sub #(.P(Q)) u(.y(y));
endmodule
