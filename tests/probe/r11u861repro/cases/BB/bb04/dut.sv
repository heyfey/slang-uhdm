module top;
  initial begin : outer
    $my_t;
    begin : inner
      $display;
    end
  end
endmodule
