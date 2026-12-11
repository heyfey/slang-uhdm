module top #(parameter type T = logic [7:0])(input logic [31:0] a, output logic [31:0] o [4]);
  localparam int L = 4;
  typedef logic [3:0] n_t;
  assign o[0] = {<<L{a}};
  assign o[1] = {<<T{a}};
  assign o[2] = {<<n_t{a}};
  assign o[3] = {<<byte{a}};
endmodule
