package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; } c_t;
endpackage
module kid #(parameter pk::c_t CFG = '{d: 8'h5C, e: 4'd9}) (output int q);
  if (0) begin : gt
    assign q = 0;
  end else begin : gf
    localparam int E = CFG.e * 2;
    assign q = E;
  end
endmodule
module dut(output int q); kid k0 (.q(q)); endmodule
