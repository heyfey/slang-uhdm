module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  logic signed [7:0] m [0:1][0:1];
  assign m = '{default: '{default: -1}};
  assign o = m[1][0];
endmodule
