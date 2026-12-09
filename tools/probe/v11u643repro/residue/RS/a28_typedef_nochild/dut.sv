module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  typedef logic [W:0] w_t;
  w_t v;
  assign v = d;
  assign wr = d[0];
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
