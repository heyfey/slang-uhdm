module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    initial begin
      int j;
      j = 0;
      while (j < 2) begin q = 8'(sv); j++; end
    end
  end
endmodule
