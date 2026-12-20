package pk;
  parameter logic [3:0] RSP_DEFAULT = 4'h5;
endpackage
module top(output logic [1:0][3:0] o);
  if (1) begin : g
    assign o = '{0: pk::RSP_DEFAULT, 1: 4'h1};
  end
endmodule
