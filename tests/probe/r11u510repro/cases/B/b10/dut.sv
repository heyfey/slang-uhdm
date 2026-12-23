module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  T [1:0] x;
  always_comb begin
    x = d;
    q = x;
  end
endmodule
