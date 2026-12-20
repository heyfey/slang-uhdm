interface ifc(input [3:0] i);
  struct packed { logic [3:0] f; logic [3:0] g; } s;
  assign s = {i, i};
  wire w = s.f['h1];
endinterface
module top(input [3:0] i, output y);
  ifc u(.i(i));
  assign y = u.w;
endmodule
