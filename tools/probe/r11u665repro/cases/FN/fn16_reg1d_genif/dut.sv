module top #(parameter bit EN = 1);
  if (EN) begin : g
    reg [4:0] foo [0:3];
    initial begin
      foreach (foo[ia]) foo[ia] = ia;
    end
  end
endmodule
