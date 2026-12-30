module top;
  logic [7:0] a;
  initial fork
    $my_t(a);
    #1 $my_t(a);
  join
endmodule
