
module dut;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  if (1) begin : gi u_t evt [3]; end
endmodule
