interface ifc;
  logic v;
  logic clk;
  modport mon(input v, input clk);
endinterface

module top;
  ifc i ();
  logic o;
endmodule

module top2;
  logic y;
  assign y = top.i.v;
endmodule
