module top(output logic [31:0] o);
  task automatic t(output int r); r = $size(logic [4:0]); return; endtask
  initial t(o);
endmodule
