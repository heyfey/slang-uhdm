typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  generate
    if (P) begin : g
      for (genvar k = 0; k < 2; k++) begin : f
        T w;
      end
      assign o = i;
    end
  endgenerate
endmodule
