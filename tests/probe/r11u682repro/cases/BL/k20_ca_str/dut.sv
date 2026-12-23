module top(output logic [7:0] wa);
  assign wa = $bits("ab");
endmodule
