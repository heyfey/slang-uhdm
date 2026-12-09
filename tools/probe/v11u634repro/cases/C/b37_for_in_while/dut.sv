module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      int j;
      j = 0; q = '0;
      while (j < 1) begin
        for (int k = 0; k < 2; k++) q = q + 8'(sv);
        j++;
      end
    end
  end
endmodule
