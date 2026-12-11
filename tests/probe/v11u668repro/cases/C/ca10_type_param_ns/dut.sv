module top #(parameter int N = 4, parameter type T = logic [7:0])(input T a, output logic [3:0] y);
  if (1) begin : g
    assign y = (N)'(a);
  end
endmodule
