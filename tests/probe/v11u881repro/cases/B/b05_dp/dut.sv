module top;
  defparam u.P = 0922337203685477580;
  sub u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
