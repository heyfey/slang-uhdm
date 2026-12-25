module top;
  (* k *) import "DPI-C" function int c_f(input int x);
  initial $display(c_f(1));
endmodule
