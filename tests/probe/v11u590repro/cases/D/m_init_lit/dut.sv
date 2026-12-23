module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] T;
  if (P) begin : g
    T w = 4'd3;
    assign o = i;
  end
endmodule
