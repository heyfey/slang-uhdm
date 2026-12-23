module top #(
  parameter type element_t = logic [3:0],
  parameter int Width = 4
)(
  input  element_t [Width-1:0] d,
  output element_t [Width-1:0] q
);
  assign q = d;
endmodule
