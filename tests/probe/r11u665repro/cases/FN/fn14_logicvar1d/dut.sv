module top;
  var logic [4:0] foo [0:3];
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
