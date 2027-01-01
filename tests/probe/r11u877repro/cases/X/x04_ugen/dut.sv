module top #(parameter P = 1);
  logic a, b;
  if (P == 1) begin : g
    sub u(.a(a));
    initial begin
      b = u.s;
    end
  end
endmodule
