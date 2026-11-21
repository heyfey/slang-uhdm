package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; } c_t;
endpackage
module kid #(parameter pk::c_t CFG = '{d: 8'h5C, e: 4'd9}) (output logic [1:0] o, output int q [2]);
  for (genvar j = 0; j < 2; j++) begin : g
    localparam logic B = CFG.d[j];
    localparam int E = CFG.e * 3;
    assign o[j] = B;
    assign q[j] = E;
  end
endmodule
module dut(output logic [1:0] o, output int q [2]); kid k0 (.o(o), .q(q)); endmodule
