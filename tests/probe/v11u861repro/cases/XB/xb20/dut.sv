interface ifc;
  int k;
  initial begin : b
    k = 1;
    $my_t(k);
  end
endinterface
module top;
endmodule
