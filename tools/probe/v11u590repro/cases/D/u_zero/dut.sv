typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 0; k++) begin : g
    T w;
  end
  assign o = i;
endmodule
