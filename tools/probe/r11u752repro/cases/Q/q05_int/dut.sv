package pk;
  parameter int unsigned RW = 32'd1;
  parameter logic [3:0] RSP_DEFAULT = 4'h5;
endpackage
module top(output logic [1:0][3:0] o);
  if (1) begin : g
    assign o = '{default: pk::RSP_DEFAULT};
  end
endmodule
