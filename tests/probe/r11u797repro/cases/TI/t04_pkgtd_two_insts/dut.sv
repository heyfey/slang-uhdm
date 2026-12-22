// pass 797: a package struct typedef, a module localparam of it read by member in two instances
package tp;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
endpackage
module child (output logic [7:0] b_o);
  localparam tp::it_t I = '{x: 8'd1, y: 8'd2};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a, b);
  child u0 (.b_o(a));
  child u1 (.b_o(b));
endmodule
