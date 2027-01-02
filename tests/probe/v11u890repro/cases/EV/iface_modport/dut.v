interface I();
  logic x;
  modport mp(input x);
endinterface
module top();
  I i();
endmodule
