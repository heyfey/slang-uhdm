interface ifc #(parameter int unsigned D = 128);
  localparam bit [D-1:0] P = D'(1'b1) << 7;
  logic [31:0] x;
endinterface
module top (output logic [31:0] o);
  ifc i ();
  assign o = i.x;
endmodule
