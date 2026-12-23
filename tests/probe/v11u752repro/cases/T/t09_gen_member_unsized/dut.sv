module sub(input [3:0] i, output y);
  struct packed { logic [3:0] f; logic [3:0] g; } s;
  assign s = {i, i};
  if (1) begin : g
    assign y = s.f['h1];
  end
endmodule
module top(input [3:0] i, output y);
  sub u(.i(i), .y(y));
endmodule
