// pass 797: a module-local struct localparam read by member in two instances; literal setters (control)
module child (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: 8'd1, y: 8'd2};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a, b);
  child u0 (.b_o(a));
  child u1 (.b_o(b));
endmodule
