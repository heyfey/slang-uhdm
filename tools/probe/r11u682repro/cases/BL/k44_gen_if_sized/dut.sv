module top(output logic [7:0] wa);
  if (1) begin : g
    assign wa = $bits(8'h1);
  end
endmodule
