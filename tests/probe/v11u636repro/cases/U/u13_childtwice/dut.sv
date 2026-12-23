parameter int UP = 5;
module ch(output logic [7:0] o);
  assign o = UP;
endmodule
module top(output logic [7:0] o, output logic [7:0] o2);
  ch c1(.o(o));
  ch c2(.o(o2));
endmodule
