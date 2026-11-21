package pk;
  typedef struct packed { logic [7:0] d; logic [3:0] e; } c_t;
endpackage
module kid #(parameter pk::c_t CFG = '{d: 8'h5C, e: 4'd9}, parameter int SEL = 1) (output int q);
  case (SEL)
    0: begin : c0 localparam int E = CFG.d; assign q = E; end
    default: begin : cd localparam int E = CFG.e + 1; assign q = E; end
  endcase
endmodule
module dut(output int q); kid k0 (.q(q)); endmodule
