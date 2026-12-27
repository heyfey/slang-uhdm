`define W(n) wire n
`define CAT(a, b) {a, b}
module y03a(input logic, output bit);
  `W(byte);
  assign byte = logic;
  assign bit = byte;
endmodule
module y03(input i, output [2:0] o);
  wire new;
  wire [1:0] type;
  y03a u0(.logic(i), .bit(new));
  y03a soft(.logic(new), .bit(type[0]));
  assign type[1] = soft.byte;
  assign o = `CAT(type, new);
endmodule
