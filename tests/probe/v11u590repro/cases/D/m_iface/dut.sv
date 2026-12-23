interface ifc #(parameter bit P = 1'b1) ();
  typedef logic [3:0] T;
  if (P) begin : g
    T w;
  end
endinterface
module dut(input logic [3:0] i, output logic [3:0] o);
  ifc u();
  assign o = i;
endmodule
