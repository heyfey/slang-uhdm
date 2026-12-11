module m();
logic [15:0] a[2:0];
logic d[$high(a):0];
endmodule
module top();
for (genvar i = 0; i < 2; i++) begin : g
  m u();
end
endmodule
