module sub (output logic o);
  logic [7:0] mem [(3'd1 << 2)];
  assign o = 1'b0;
endmodule
module top (output logic o);
  sub s (o);
endmodule
