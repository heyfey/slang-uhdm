typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g1
    if (P) begin : g2
      if (P) begin : g3
        T w;
        assign o = i;
      end
    end
  end
endmodule
