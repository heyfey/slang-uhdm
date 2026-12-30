interface ifc_b;
  parameter P = 3'b101;
  logic [P:0] q;
endinterface
module mB_bi (output logic [7:0] o);
  ifc_b u();
  assign o = 8'd0;
endmodule
