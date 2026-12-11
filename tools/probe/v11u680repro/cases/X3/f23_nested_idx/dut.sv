module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  logic [7:0] m [0:1][0:1];
  assign m = '{0: '{default: 8'h11}, default: '{default: 8'h22}};
  assign o = m[1][0];
endmodule
