module leaf;
  logic [3:0] v;
endmodule
module mid;
  leaf u [2][2] ();
endmodule
module top (output logic [3:0] y);
  mid m ();
  assign m.u[0][1].v = 4'h1;
  assign y = 4'h0;
endmodule
