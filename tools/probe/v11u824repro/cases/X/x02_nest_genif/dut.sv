interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

module outer;
  module nm (ifc.mon m, output logic o);
    if ($bits(m.d) > 2) begin : g
      assign o = m.v;
    end
  endmodule
endmodule

module top;
  outer o ();
endmodule
