module child #(parameter int W = 4) (output logic [W-1:0] o);
  typedef struct packed {
    logic [W-1:0] a;
    logic b;
  } s_t;
  localparam s_t P = '{a: 3, b: 1'b1};
  assign o = P.a;
endmodule
module top(output logic [3:0] o1, output logic [7:0] o2);
  child #(.W(4)) u1(.o(o1));
  child #(.W(8)) u2(.o(o2));
endmodule
