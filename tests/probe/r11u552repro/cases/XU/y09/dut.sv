parameter int unsigned A = 2;
module m #(parameter int unsigned P = A)(output logic [31:0] o);
  assign o = 32'd0;
endmodule
module top(output logic [31:0] o);
  m u(.o(o));
endmodule
