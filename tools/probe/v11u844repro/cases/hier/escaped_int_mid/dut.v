module leaf(output w);
  assign w = 1;
endmodule
module sub(output o);
  leaf \int ();
  assign o = 0;
endmodule
module top(output o);
  sub u();
  assign o = u.\int .w;
endmodule
