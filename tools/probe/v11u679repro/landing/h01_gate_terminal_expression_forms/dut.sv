module top(input wire a, input wire b, input wire c, input wire en, input wire rst,
           input wire [3:0] d, input wire [1:0] i,
           output wire o1, output wire o2, output wire o3, output wire o4,
           output wire o5, output wire o6, output wire o7, output wire o8);
  and a1(o1, a & b & c, c | (a & b));
  bufif1 b1(o2, d[i], en & ~rst);
  not n1(o3, (a ? b : c));
  nand n2(o4, (a ^ b) ? (b & c) : ~c, {a, b} == 2'b10);
  or r1(o5, d[i + 1'b1], d[{a, b}], d[3:2] == i);
  xor x1(o6, logic'(a & b), 1'(c), $unsigned(en));
  bufif0 b2(o7, a, !en || rst);
  notif1 n3(o8, -a, (en));
endmodule
