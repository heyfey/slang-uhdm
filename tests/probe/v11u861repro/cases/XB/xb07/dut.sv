module top;
  int k;
  initial fork : f1
    $my_t(k);
    k = 1;
  join_none
endmodule
