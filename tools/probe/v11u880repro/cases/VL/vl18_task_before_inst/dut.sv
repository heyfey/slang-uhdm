module sub (output S);
  assign S = 1'b1;
endmodule
module m (input g, output reg y);
  task t; y = sel; endtask
  assign w = g;
  sub u (.S(sel));
endmodule
