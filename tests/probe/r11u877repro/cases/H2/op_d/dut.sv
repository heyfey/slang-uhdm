module sub;
  logic s;
endmodule

module top;
  sub u[3:0] ();
  initial begin
    $display(u[1 + 1].s);
  end
endmodule
