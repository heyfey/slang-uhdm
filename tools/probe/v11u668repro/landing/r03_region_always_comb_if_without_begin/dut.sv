module top(input logic a, input logic b, output logic y, output logic z);
  generate
    always_comb
      if (a) y = b;
      else y = 1'b0;
    always_comb begin
      z = a & b;
    end
  endgenerate
endmodule
