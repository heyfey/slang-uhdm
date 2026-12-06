interface ia;
  logic [3:0] a;
  modport mp (input a);
endinterface
interface ib;
  logic [7:0] a;
  modport mp (input a);
endinterface
module m (interface.mp p);
endmodule
module top;
  ia i ();
  ib j ();
  m u1 (.p(i));
  m u2 (.p(j));
endmodule
