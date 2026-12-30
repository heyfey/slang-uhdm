module sub #(parameter P = 1);
  initial begin : b
    begin : inner
      $display(P);
    end
    $my_t(P);
  end
endmodule
module top;
  sub #(2) u();
endmodule
