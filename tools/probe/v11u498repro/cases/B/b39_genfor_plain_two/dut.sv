package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; logic f; } c_t;
endpackage
module kid #(parameter pk::c_t CFG = '{d: 8'h5C, e: 4'd9, f: 1'b1}) (output int q [3]);
  for (genvar j = 0; j < 3; j++) begin : g
    localparam int E = CFG.e;
    localparam int F = CFG.f + CFG.d;
    assign q[j] = E + F;
  end
endmodule
module dut(output int q [3]); kid k0 (.q(q)); endmodule
