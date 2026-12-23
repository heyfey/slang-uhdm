interface ifc;
  logic d;
endinterface
module user(ifc p, output o);
  assign o = p.d;
endmodule
module top;
  ifc x(), y();
  logic o1, o2;
  user u1 (.p(x), .o(o1)), u2 (.p(y), .o(o2));
endmodule
