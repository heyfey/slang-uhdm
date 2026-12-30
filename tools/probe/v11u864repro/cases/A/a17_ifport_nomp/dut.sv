interface intf;
  logic x;
endinterface
module M(intf i, output logic b);
endmodule
module top;
  intf i [1:0] ();
  logic [1:0] b;
  M m [1:0] (.*);
endmodule
