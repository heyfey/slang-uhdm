interface pchan #(parameter int W = 4);
  logic [W-1:0] data;
endinterface
module gen_user (interface g, output logic [7:0] q);
  assign q = 8'(g.data);
endmodule
module typ_user (pchan t, output logic [7:0] q);
  assign q = 8'(t.data);
endmodule
module top (output logic [7:0] q, output logic [7:0] r);
  pchan #(.W(6)) c0 ();
  gen_user u (.g(c0), .q(q));
  typ_user v (.t(c0), .q(r));
endmodule
