package pk;
  parameter logic [7:0] K = 8'h5a;
endpackage
module m #(
  parameter logic [7:0] P = pk::K
) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o);
  m u(.o(o));
endmodule
