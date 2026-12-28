// v848 grid K (kinds x texts parseName still threw on): kind intf, escaped name \\
interface \\ ;
  logic a;
endinterface
module top(input logic i, output logic o);
  \\ u ();
  assign u.a = i;
  assign o = u.a;
endmodule
