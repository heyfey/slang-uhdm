module top;
  wire [4:0] foo [0:3];
  initial begin
    foreach (foo[ia]) $display(foo[ia]);
  end
endmodule
