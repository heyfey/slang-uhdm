interface ifc;
  initial begin : b
    int k;
    k = 1;
    $my_t(k);
  end
endinterface
module top;
  ifc i();
endmodule
