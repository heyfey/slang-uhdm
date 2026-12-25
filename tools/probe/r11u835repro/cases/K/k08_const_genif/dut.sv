module top(output logic [3:0] out);
  const int value = 3;
  if (1) begin : g
    assign out = value;
  end
endmodule
