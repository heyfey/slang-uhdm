package pk;
  parameter logic [3:0] RSP_DEFAULT = 4'h5;
endpackage
module top(output logic [1:0][3:0] o);
  always_comb o = '{default: pk::RSP_DEFAULT};
endmodule
