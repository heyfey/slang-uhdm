module top(output wire [3:0] o);
  let A = 1;
  assign #1 o = A;
endmodule
