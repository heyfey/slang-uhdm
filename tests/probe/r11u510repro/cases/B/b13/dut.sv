module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  for (genvar i = 0; i < 1; i++) begin : g
    T [1:0] x;
    assign x = d;
    assign q = x;
  end
endmodule
