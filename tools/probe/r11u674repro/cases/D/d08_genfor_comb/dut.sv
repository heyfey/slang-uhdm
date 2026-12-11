module top (input logic [7:0] a, output logic [7:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [7:0] s, f;
    always_comb begin
      s = a;
      f = s;
      y[r] = f;
    end
  end
endmodule
