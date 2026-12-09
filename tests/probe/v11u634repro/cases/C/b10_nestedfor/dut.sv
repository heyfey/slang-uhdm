module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      q = '0;
      for (int k = 0; k < 2; k++)
        for (int j = 0; j < 2; j++) q = q + 8'(sv);
    end
  end
endmodule
