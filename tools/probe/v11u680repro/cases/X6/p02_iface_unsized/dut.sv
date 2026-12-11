interface ifc;
  logic [1:0][3:0] iv = '{0: 'h1, default: 'h2};
endinterface
module top(output logic [7:0] o);
  ifc u();
  assign o = u.iv;
endmodule
