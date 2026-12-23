module top(output logic [7:0] wa);
  logic [$bits('h1)-1:0] v;
  assign wa = v[7:0];
endmodule
