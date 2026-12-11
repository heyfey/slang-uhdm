module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  real m [0:1];
  assign m = '{default: 1.5};
  assign o = (m[0] > 1.0) ? 8'h1 : 8'h0;
endmodule
