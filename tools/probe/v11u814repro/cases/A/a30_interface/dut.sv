interface ifc #(parameter int SH = 5) ();
  logic [11:0] y;
  assign y = {4'b0001 << 2, 1'b0};
endinterface

module top(input logic en, output logic [11:0] y);
  ifc #(.SH(9)) i0();
  assign y = i0.y;
endmodule
