typedef logic [3:0] T;
program prg #(parameter bit P = 1'b1) ();
  if (P) begin : g
    T w;
  end
endprogram
module dut(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
