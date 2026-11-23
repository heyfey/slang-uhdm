module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  localparam type U = T;
  U [1:0] x;
  assign x = d;
  assign q = x;
endmodule
