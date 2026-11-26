module dut (input logic [3:0] a, output logic [3:0] o);
  typedef logic [$bits(logic [3:0])-1:0] n_t;
  n_t v;
  assign v = a;
  assign o = v;
endmodule
