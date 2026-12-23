module top;
  int a;
  initial begin
    $write(, a);
    $display(, , a);
    $strobe(, a);
    $info(, a);
    $warning(, a);
  end
  final $display(, a);
  always @(a) $monitor(, a);
endmodule
