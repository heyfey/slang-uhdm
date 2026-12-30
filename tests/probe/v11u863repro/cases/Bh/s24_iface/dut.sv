interface ifc_h;
  parameter P = 'h5;
  logic [P:0] q;
endinterface
module mB_hi (output logic [7:0] o);
  ifc_h u();
  assign o = 8'd0;
endmodule
