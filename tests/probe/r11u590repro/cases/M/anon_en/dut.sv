module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    enum logic {A, B} w;
    assign o = i;
  end
endmodule
