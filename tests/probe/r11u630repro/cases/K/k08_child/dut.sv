module sub #(parameter EXT = 1) (output [1:0] w);
  assign w = {&EXT, !EXT};
endmodule
module dut (output [1:0] w, output [1:0] v);
  sub #(.EXT(3)) u(.w(w));
  sub u2(.w(v));
endmodule
