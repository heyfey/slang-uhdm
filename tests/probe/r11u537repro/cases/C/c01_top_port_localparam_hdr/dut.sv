module top #(
  parameter int signed Width = 4,
  localparam int Log2Width = $clog2(Width)
)(
  input  logic [Log2Width:0] a_i,
  output logic [Log2Width:0] b_o
);
  assign b_o = a_i;
endmodule
