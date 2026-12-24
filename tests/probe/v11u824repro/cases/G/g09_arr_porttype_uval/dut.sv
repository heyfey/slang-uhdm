interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  modport mon(input d, input v, input clk);
endinterface


module D #(parameter int P) (ifc.mon m [2], output logic o, output logic [$bits(m[0].d)-1:0] q);
  assign q = m[0].d;
  assign o = m[0].v;
endmodule

module top;
  ifc i ();
  ifc ia [2] ();
  logic o, o2;
  if (0) begin : g
    D #(.P(1)) u (.m(ia), .o(o), .q());
  end
endmodule
