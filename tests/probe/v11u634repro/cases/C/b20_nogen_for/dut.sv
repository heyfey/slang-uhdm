module top(input logic [3:0] sv, output logic [7:0] q);
  always_comb begin
      q = '0;
      for (int k = 0; k < 2; k++) q = q + 8'(sv);
  end
endmodule
