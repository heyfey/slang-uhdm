module top(output logic [7:0] o);
  logic [5:0] w;
  assign w = '0;
  assign o = $bits(w) ^ 8'd1;
endmodule
