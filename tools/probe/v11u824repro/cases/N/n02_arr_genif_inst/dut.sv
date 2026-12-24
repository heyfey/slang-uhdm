interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  modport mon(input d, input v, input clk);
endinterface


module D (ifc.mon m [2], output logic o);
  if (m[0].W > 2) begin : g
    assign o = m[0].v;
  end else begin : h
    assign o = 1'b0;
  end
endmodule

module top;
  ifc i ();
  ifc ia [2] ();
  logic o, o2;
  D u (.m(ia), .o(o));
endmodule
