module a;
  b u();
  initial begin : bl
    $display(1);
  end
endmodule
module b;
  a u();
endmodule
