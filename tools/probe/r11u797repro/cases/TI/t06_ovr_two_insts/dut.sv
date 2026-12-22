// pass 797: a module-local struct parameter read by member, two instances with different overrides
module child #(parameter logic [7:0] V = 8'd2) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: 8'd1, y: V};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a, b);
  child #(.V(8'd3)) u0 (.b_o(a));
  child #(.V(8'd4)) u1 (.b_o(b));
endmodule
