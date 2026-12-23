module leaf(output [1:0] po, input pi);
  assign po = {pi, ~pi};
endmodule
module top(input k, output o1, output o0);
  leaf ux({o1, o0}, k);
endmodule
