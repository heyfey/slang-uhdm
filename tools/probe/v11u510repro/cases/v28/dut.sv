module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  always_comb begin
    T [1:0] v;
    v = d;
    q = v;
  end
endmodule
