module top #(parameter int W = 8) (input logic [W-1:0] a, output logic [W-1:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [W-1:0] s, f;
    assign s = a;
    assign f = s;
    assign y[r] = f;
  end
endmodule
