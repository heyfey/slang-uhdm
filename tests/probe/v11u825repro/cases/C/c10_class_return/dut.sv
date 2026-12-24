module top(output logic [31:0] o);
  class K; function int g(); return $size(logic [4:0]); endfunction endclass
  initial begin K h = new; o = h.g(); end
endmodule
