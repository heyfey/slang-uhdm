module sub(output logic o);
  enum logic [1:0] {KA, KB} [1:0] ev;
  assign ev = '0;
  assign o = (ev[0] == KB);
endmodule
module top(output logic a, output logic b);
  sub u1(.o(a));
  assign b = 1'b0;
endmodule
