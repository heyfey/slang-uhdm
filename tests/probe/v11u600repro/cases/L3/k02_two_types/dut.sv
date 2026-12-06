interface ia;
  logic [3:0] a;
  modport mp (input a);
endinterface
interface ib;
  logic [7:0] a;
  modport mp (input a);
endinterface
module m (interface.mp p, interface.mp q, output logic [3:0] y);
  assign y = p.a ^ q.a[3:0];
endmodule
module top (output logic [3:0] y);
  ia i ();
  ib j ();
  m u (.p(i), .q(j), .y(y));
endmodule
