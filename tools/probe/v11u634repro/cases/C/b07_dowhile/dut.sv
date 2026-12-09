module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_comb begin
      int k;
      k = 0; q = '0;
      do begin q = q + 8'(sv); k++; end while (k < 2);
    end
  end
endmodule
