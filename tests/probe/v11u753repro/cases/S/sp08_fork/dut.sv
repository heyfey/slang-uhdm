module top;
  initial fork
    begin
      typedef int q_t[$];
      q_t q;
      $display(0);
    end
  join
endmodule
