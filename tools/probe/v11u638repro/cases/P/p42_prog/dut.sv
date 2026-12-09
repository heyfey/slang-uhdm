typedef logic [3:0] T;
program prg #(parameter int N = 2)(input T [N-1:0] x);
  initial $display(x);
endprogram
