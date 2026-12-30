module a;
  b u();
  initial begin : bl
    $my_t(1);
  end
endmodule
module b;
  a u();
endmodule
