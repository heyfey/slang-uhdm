module top(input int x, output logic [2:0] z);
  for (genvar i = 0; i < 3; i = i + 1) begin : g
    assign z[i] = x matches 5 ? 0 : 1;
  end
endmodule
