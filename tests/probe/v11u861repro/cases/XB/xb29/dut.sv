module a;
  b u();
  initial begin : bl
    begin : inner
      $display(1);
    end
    $my_t(1);
  end
endmodule
module b;
  a u();
endmodule
