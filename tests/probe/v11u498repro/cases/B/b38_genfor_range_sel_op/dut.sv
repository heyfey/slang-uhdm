package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; } c_t;
endpackage
module kid #(parameter pk::c_t CFG = '{d: 8'h5C, e: 4'd9}) (output int q [2]);
  for (genvar j = 0; j < 2; j++) begin : g
    localparam int E = CFG.e[1:0] * 3;
    assign q[j] = E;
  end
endmodule
module dut(output int q [2]); kid k0 (.q(q)); endmodule
