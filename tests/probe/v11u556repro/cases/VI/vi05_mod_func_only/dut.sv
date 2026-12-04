int label = 7;
module top(output int o);
  function automatic int get(); return label; endfunction
  initial $display(get());
  assign o = 1;
endmodule
