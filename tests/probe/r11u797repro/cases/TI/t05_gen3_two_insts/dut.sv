// pass 797: a module-local struct localparam read by member inside a three-iteration generate loop, two instances
module child (output logic [7:0] b_o [3]);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: 8'd1, y: 8'd2};
  for (genvar i = 0; i < 3; i++) begin : g
    assign b_o[i] = I.y;
  end
endmodule
module dut (output logic [7:0] a [3], b [3]);
  child u0 (.b_o(a));
  child u1 (.b_o(b));
endmodule
