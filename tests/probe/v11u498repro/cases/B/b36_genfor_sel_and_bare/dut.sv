package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; } c_t;
  localparam c_t C = '{d: 8'hA6, e: 4'd3};
endpackage
module kid #(parameter pk::c_t CFG = pk::C) (output int o [2]);
  for (genvar j = 0; j < 2; j++) begin : g
    localparam int B = CFG.d[j] + j;
    assign o[j] = B;
  end
endmodule
module dut(output int o [2]); kid k0 (.o(o)); endmodule
