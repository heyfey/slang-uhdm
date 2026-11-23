module top #(
  parameter type element_t = logic [3:0],
  parameter int signed Width = 4,
  localparam int Log2Width = $clog2(Width)
)(
  input  logic [Log2Width:0] f,
  input  element_t [Width-1:0] d,
  output element_t [Width-1:0] q
);
  element_t [Width-1:0] x;
  assign x = d;
  assign q = x;
endmodule
