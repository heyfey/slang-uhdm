module child(input logic [3:0] a, output logic [3:0] o);
  assign o = a;
endmodule
module dut(input logic [15:0] a, output logic [15:0] o_flat);
  for (genvar i = 0; i < 2; i++) begin : gi
    for (genvar w = 0; w < 2; w++) begin : gw
      child c(.a(a[(i*2
                     +w)*4 +: 4]), .o(o_flat[i*8+w*4 +: 4]));
    end
  end
endmodule
