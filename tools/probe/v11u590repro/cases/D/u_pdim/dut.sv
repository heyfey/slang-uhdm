typedef logic [3:0] T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T [1:0] w;
    assign o = i;
  end
endmodule
