module top(output logic [3:0] o);
  assign o = 4'hc ~^ 4'h3;
endmodule
