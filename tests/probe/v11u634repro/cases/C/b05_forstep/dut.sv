module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      q = '0;
      for (int k = 0; k < 20; k = k + 8'(sv)) q = q + 1;
    end
  end
endmodule
