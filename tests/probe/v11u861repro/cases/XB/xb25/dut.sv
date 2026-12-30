module sub #(parameter P);
  initial begin : b
    begin : inner
      $display(P);
    end
    $my_t(P);
  end
endmodule
module top;
  sub #(1) u();
endmodule
