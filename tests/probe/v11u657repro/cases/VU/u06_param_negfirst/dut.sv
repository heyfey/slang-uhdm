module dut #(parameter int W = 7) (input logic [6:0] d, output logic [6:0] q);
  logic [-1+W:0] v;
  assign v = d;
  assign q = v;
endmodule
