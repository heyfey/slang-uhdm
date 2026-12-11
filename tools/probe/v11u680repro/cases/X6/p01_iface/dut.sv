interface ifc;
  logic [1:0][3:0] iv = '{default: 4'h9};
endinterface
module top(output logic [7:0] o);
  ifc u();
  assign o = u.iv;
endmodule
