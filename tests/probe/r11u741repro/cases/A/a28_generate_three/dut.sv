class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
module m;
  for (genvar i = 0; i < 3; i++) begin : g
    X a;
    Y b;
  end
  if (1) begin : c
    Y d;
  end
endmodule
module top;
  m u1();
  m u2();
  m u3();
endmodule
