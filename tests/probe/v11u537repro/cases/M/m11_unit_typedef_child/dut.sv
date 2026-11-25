typedef struct packed {
  logic [3:0] a;
  logic b;
} s_t;
module child(output logic o);
  localparam s_t P = '{a: 4'd1, b: 1'b1};
  assign o = P.b;
endmodule
module top(output logic o);
  child u(.o(o));
endmodule
