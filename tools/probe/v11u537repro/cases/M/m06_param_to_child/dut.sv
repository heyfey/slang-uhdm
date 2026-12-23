module child #(parameter logic [3:0] V = 0) (output logic [3:0] o);
  assign o = V;
endmodule
module top(output logic [3:0] o);
  typedef struct packed {
    logic [3:0] a;
    logic [3:0] b;
  } s_t;
  localparam s_t P = '{a: 4'd1, b: 4'd2};
  child #(.V(P.b)) u(.o(o));
endmodule
