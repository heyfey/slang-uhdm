module top #(parameter int Width = 4) (a_i, b_o);
  localparam int L = $clog2(Width);
  input  logic [L:0] a_i;
  output logic [L:0] b_o;
  assign b_o = a_i;
endmodule
