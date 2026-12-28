// v848 grid K (kinds x texts parseName still threw on): kind intf, escaped name \a[\b]
interface \a[\b] ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \a[\b] u ();
  assign u.a = i;
  assign o = u.a;
endmodule
