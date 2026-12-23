module child #(parameter int W = 1) (output logic [3:0] o);
  typedef struct packed {
    logic [3:0] a;
  } s_t;
  localparam s_t P = '{a: W};
  assign o = P.a;
endmodule
module top(output logic [3:0] o1, output logic [3:0] o2);
  child #(.W(3)) u1(.o(o1));
  child #(.W(5)) u2(.o(o2));
endmodule
