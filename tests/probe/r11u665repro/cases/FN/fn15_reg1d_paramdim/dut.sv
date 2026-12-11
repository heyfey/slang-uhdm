module top #(parameter int N = 4);
  reg [4:0] foo [N];
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
