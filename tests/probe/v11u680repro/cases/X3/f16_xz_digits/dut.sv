module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  logic [7:0] m [0:1];
  assign m = '{default: 8'b1x0z_0101};
  assign o = m[0];
endmodule
