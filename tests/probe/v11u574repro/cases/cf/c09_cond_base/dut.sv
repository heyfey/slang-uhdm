module child(input logic [3:0] a, output logic [3:0] o);
  assign o = a;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o_flat);
  for (genvar i = 0; i < 4; i++) begin : gi
    child c(.a(a[(i > 1 ? i : 0)*4 +: 4]), .o(o_flat[i*4 +: 4]));
  end
endmodule
