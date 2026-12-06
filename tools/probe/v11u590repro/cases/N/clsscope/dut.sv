class C;
  typedef logic [3:0] T;
endclass
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    C::T w;
    assign o = i;
  end
endmodule
