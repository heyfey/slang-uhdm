interface types;
  logic [3:0] v;
endinterface
module pm (types t, output logic [3:0] d);
  assign d = t.v;
endmodule
module top (output logic [3:0] y);
  types t ();
  logic [3:0] d;
  pm ps[2] (.*);
  assign y = t.v;
endmodule
