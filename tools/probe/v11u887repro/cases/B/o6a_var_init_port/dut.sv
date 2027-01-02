module c(input e);
endmodule
module top();
  integer cyc = 0;
  c u(.e(~cyc[0]));
endmodule
