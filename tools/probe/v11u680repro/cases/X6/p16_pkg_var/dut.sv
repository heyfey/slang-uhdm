package pk;
  logic [1:0][3:0] pv = '{default: 4'hB};
endpackage
module top(output logic [7:0] o);
  assign o = pk::pv;
endmodule
