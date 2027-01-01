module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output reg y);
  assign w = g & sel;
  sub u (.S(sel));
  task t; y = sel; endtask
endmodule
