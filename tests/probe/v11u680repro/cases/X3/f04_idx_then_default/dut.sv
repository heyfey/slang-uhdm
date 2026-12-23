module top #(parameter P = 8'h3C)(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] LP = 8'h5A;
  logic [7:0] m [0:3];
  assign m = '{0: 8'h01, default: 8'h02};
  assign o = m[0];
endmodule
