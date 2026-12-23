module top #(parameter int N = 2)(input logic [7:0] a, output logic [5:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[2*i+1:2*i] = (N)'(a);
  end
endmodule
