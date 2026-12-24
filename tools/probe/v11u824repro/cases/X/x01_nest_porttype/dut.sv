interface ifc;
  logic [3:0] d;
  logic v;
  modport mon(input d, input v);
endinterface

module outer;
  module nm (ifc.mon m, output logic [$bits(m.d)-1:0] q);
    assign q = m.d;
  endmodule
endmodule

module top;
  outer o ();
endmodule
