module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      logic [1:0] arr [2];
      q = '0;
      foreach (arr[k]) q = q + 8'(sv);
    end
  end
endmodule
