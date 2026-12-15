class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    Y v;
  end
  if (1) begin : h
    X w;
  end
endmodule
