module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  logic [3:0] m [0:1];
  assign m = '{default: 4'h3};
  assign o = {4'h0, m[1]};
endmodule
