module core #(parameter int unsigned P [1:0][0:1] = '{default: {32'b0, 32'b0}}) (output logic [31:0] o);
  assign o = P[0][1];
endmodule
module top(output logic [31:0] o);
  core #(.P('{'{5, 1}, '{9, 2}})) v(.o);
endmodule
