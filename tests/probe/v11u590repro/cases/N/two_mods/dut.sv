typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
module dut2 #(parameter bit P = 1'b1) ();
  if (P) begin : g
    T w;
  end
endmodule
