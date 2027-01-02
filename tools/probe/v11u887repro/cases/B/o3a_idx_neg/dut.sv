module c(input w);
endmodule
module top(input [-12:-9] i);
  c u(.w(i[-12]));
endmodule
