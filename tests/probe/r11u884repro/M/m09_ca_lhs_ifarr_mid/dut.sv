interface bif;
  logic [3:0] v;
endinterface
module mid;
  bif f [2] ();
endmodule
module top (output logic [3:0] y);
  mid m ();
  assign m.f[1].v = 4'h1;
  assign y = 4'h0;
endmodule
