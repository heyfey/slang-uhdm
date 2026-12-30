interface intf;
  logic x;
  modport mp(input x);
endinterface
module M(intf.mp i, output logic b);
endmodule
module top;
  intf i [1:0] ();
  logic [1:0] b;
  M m [1:0] (.i, .b);
endmodule
