module top (input logic [7:0] a, output logic [7:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [7:0] s;
    if (1) begin : e
      always_comb begin
        s = a;
        y[r] = s;
      end
    end
  end
endmodule
