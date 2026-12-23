module top();
logic [15:0] a[1:0];
for (genvar i = 0; i < 3; i++) begin : g
  logic d[$high(a)+i:0];
end
endmodule
