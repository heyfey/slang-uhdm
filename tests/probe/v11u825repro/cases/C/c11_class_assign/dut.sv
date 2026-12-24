module top(output logic [31:0] o);
  class K; function int g(); int r; r = $size(logic [4:0]); return r; endfunction endclass
  initial begin K h = new; o = h.g(); end
endmodule
