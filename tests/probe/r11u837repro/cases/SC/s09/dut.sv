module child(output logic [31:0] o);
  assign o = $rtoi(21.37);
endmodule
module top(input logic [3:0] x, output logic [31:0] o, output logic [31:0] p,
           output logic [3:0] w);
  child a(.o(o));
  child b(.o(p));
  assign w = x;
endmodule
