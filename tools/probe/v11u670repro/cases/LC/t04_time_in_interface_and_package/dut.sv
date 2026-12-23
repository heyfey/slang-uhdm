package pk;
  typedef time stamp_t;
  time gt;
endpackage
interface ifc;
  time t;
  pk::stamp_t st;
endinterface
module top(output int a, output int b, output int c);
  ifc i();
  assign a = $bits(i.t);
  assign b = $bits(i.st);
  assign c = $bits(pk::gt);
endmodule
