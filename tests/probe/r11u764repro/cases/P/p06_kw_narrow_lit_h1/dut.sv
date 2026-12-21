package pk;
  parameter int W = 32;
  parameter logic [31:0] D = 32'hac533bf4;
endpackage
module c import pk::*; #(
  parameter logic [31:0] P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module top import pk::*; #(
  parameter logic [31:0] Q = D
) (output logic o);
  c #(.P(Q)) u(.o(o));
endmodule
