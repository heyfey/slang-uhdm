module c(input e);
endmodule
module top();
  integer cyc;
  c u(.e(~cyc[0]));
endmodule
