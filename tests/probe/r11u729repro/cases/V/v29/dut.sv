module core #(parameter int unsigned P [1:0] = '{3, 4}) (output logic [31:0] o);
  assign o = '0;
endmodule
module top(output logic [31:0] o);
  core #(.P('{1, 2})) v(.o);
endmodule
