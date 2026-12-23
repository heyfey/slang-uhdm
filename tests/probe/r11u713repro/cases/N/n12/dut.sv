typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module sub(input logic [63:0] r, output logic [63:0] o);
  sh_t x [2];
  assign x[0] = r;
  assign o = x[0];
endmodule
module top(input logic [63:0] r, output logic [63:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(r, o[i]);
  end
endmodule
