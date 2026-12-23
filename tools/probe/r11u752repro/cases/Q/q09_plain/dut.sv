package pk;
  parameter logic [3:0] RSP_DEFAULT = 4'h5;
endpackage
module top(output logic [3:0] o);
  if (1) begin : g
    assign o = pk::RSP_DEFAULT;
  end
endmodule
