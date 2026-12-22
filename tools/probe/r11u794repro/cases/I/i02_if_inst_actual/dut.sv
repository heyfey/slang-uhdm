interface leaf(input a, output b);
endinterface
interface hold;
  leaf u(.a(n), .b(m));
endinterface
module top;
  hold h();
endmodule
