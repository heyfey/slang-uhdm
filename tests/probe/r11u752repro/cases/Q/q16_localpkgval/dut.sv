package pk;
  localparam logic [3:0] RSP_DEFAULT = 4'h5;
endpackage
module top(output logic [1:0][3:0] o);
  assign o = '{default: pk::RSP_DEFAULT};
endmodule
