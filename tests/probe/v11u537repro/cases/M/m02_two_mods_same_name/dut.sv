module m1(output logic [3:0] o);
  typedef struct packed {
    logic [3:0] a;
  } s_t;
  localparam s_t P = '{a: 4'd9};
  assign o = P.a;
endmodule
module m2(output logic o);
  typedef struct packed {
    logic a;
  } s_t;
  localparam s_t P = '{a: 1'b1};
  assign o = P.a;
endmodule
module top(output logic [3:0] o1, output logic o2);
  m1 u1(.o(o1));
  m2 u2(.o(o2));
endmodule
