module top #(
  parameter int W = 4,
  parameter type element_t = logic [3:0]
)(
  input  element_t [W-1:0] d,
  output element_t [W-1:0] q
);
  assign q = d;
endmodule
