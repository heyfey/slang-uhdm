package p;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
endpackage
module sub #(parameter p::s_t P = '0) (output logic [2:0] y);
  assign y = P;
endmodule
module dut #(parameter p::s_t Q = '{a: 2'd2, b: 1'b1}) (output logic [2:0] y);
  if (1) begin : g
    sub #(.P(Q)) u (.y(y));
  end
endmodule
