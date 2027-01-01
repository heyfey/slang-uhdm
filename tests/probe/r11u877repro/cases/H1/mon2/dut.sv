module sub(input logic a);
  logic s;
  assign s = a;
endmodule

module top;
  logic a;
  sub u(.a(a));
  initial begin
    $display(a, u.s);
  end
endmodule
