module top(input logic [7:0] a, output logic [5:0] y);
  for (genvar i = 1; i < 3; i++) begin : g
    assign y[i*2+1:i*2] = (i)'(a);
  end
endmodule
