// task 848 grid C: a hierarchical path that starts at its own escaped module name (Icarus escape1.v's \$I178 .a.rcv)
module test(input logic [15:0] d);
  logic [15:0] rcv;
  assign rcv = d;
endmodule
module \I178 (input logic [15:0] d, output logic [15:0] o);
  test a (.d(d));
  assign o = \I178 .a.rcv;
endmodule
